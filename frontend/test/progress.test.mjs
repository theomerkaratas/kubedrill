import test from 'node:test';
import assert from 'node:assert/strict';
import { KEEP, apply, createProgress, emptyState, normalize, readLegacy } from '../src/progress.js';

class FakeStorage {
  #map = new Map();
  get length() { return this.#map.size; }
  key(i) { return [...this.#map.keys()][i] ?? null; }
  getItem(k) { return this.#map.has(k) ? this.#map.get(k) : null; }
  setItem(k, v) { this.#map.set(k, String(v)); }
  removeItem(k) { this.#map.delete(k); }
  keys() { return [...this.#map.keys()]; }
}

// An in-memory stand-in for /api/progress with the same merge rules as the Go service.
function fakeServer() {
  const server = {
    solved: {}, sessions: {}, answers: {}, log: [], down: false, status: null, imports: 0,
    async fetch(url, init = {}) {
      const method = init.method ?? 'GET';
      server.log.push(`${method} ${url}`);
      if (server.down) throw new TypeError('network down');
      const reply = (status, body) => ({ ok: status < 300, status, json: async () => body });
      if (server.status) return reply(server.status, {});
      const body = init.body ? JSON.parse(init.body) : undefined;
      let m;
      if (method === 'GET' && url === '/api/progress/all') {
        return reply(200, { solved: server.solved, sessions: Object.values(server.sessions), answers: server.answers });
      }
      if (method === 'PUT' && (m = url.match(/^\/api\/progress\/solved\/(.+)$/))) {
        const id = decodeURIComponent(m[1]);
        if (id === 'bad!') return reply(400, {});
        server.solved[id] = { ...server.solved[id], ...body };
        return reply(204);
      }
      if (method === 'PUT' && (m = url.match(/^\/api\/progress\/sessions\/(.+)$/))) {
        server.sessions[m[1]] = body;
        return reply(204);
      }
      if (method === 'PUT' && (m = url.match(/^\/api\/progress\/answers\/(.+)$/))) {
        server.answers[m[1]] = body;
        return reply(204);
      }
      if (method === 'POST' && url === '/api/progress/answers/clear') {
        for (const id of body.ids) delete server.answers[id];
        return reply(204);
      }
      if (method === 'POST' && url === '/api/progress/import') {
        server.imports++;
        for (const [id, r] of Object.entries(body.solved)) server.solved[id] = { ...r, ...server.solved[id] };
        for (const s of body.sessions) server.sessions[s.id] ??= s;
        for (const [id, a] of Object.entries(body.answers)) server.answers[id] ??= a;
        return reply(200, { skipped: 0 });
      }
      return reply(404, {});
    },
  };
  return server;
}

const timers = { set: () => 0, clear: () => {} }; // nothing runs by itself in a test
const make = (storage, server) => createProgress({ storage, fetch: (u, i) => server.fetch(u, i), timers });
const user = { id: 7 };
const session = (id, ended, extra = {}) => ({ id, examKey: 'cka', exam: 'CKA', area: 'Helm', topic: 'Helm', total: 3,
  started: ended - 1000, ended, solved: [], answered: [], ...extra });

// What a browser that has used the app so far holds.
function legacyStorage() {
  const s = new FakeStorage();
  s.setItem('solved:7', JSON.stringify(['helm-01-a', 'kcna-02-b']));
  s.setItem('solved:7:sessions:results', JSON.stringify({ 'helm-01-a': { minutes: 4, score: '3 / 3 checks' } }));
  s.setItem('solved:7:sessions', JSON.stringify([session('s1', 5000)]));
  s.setItem('solved:7:quiz:/kcna/mobile', JSON.stringify({ 'kcna-02-b': { text: 'Pods', correct: true } }));
  s.setItem('solved:7:quiz:legacy-x', JSON.stringify({ 'kcna-03-c': { text: 'Nodes', correct: false } }));
  s.setItem('solved:7:prepared', JSON.stringify(['helm-01-a'])); // belongs to the cluster: not progress
  s.setItem('solved:8', JSON.stringify(['someone-else'])); // another account
  return s;
}

test('apply: every kind of change', () => {
  const s = emptyState();
  apply(s, { t: 'solved', id: 'a' });
  apply(s, { t: 'solved', id: 'a', result: { minutes: 3, score: '1 / 1' } });
  apply(s, { t: 'solved', id: 'a' }); // a plain mark keeps the result
  apply(s, { t: 'solved', id: 'a', result: { minutes: 5, junk: 1 } }); // only known fields; a new minutes value replaces
  assert.deepEqual(s.solved, { a: { minutes: 5, score: '1 / 1' } });
  apply(s, { t: 'answer', id: 'q', answer: { text: 'x', correct: 1 } });
  assert.deepEqual(s.answers.q, { text: 'x', correct: true });
  apply(s, { t: 'clear', ids: ['q', 'nope'] });
  assert.deepEqual(s.answers, {});
  apply(s, { t: 'session', session: session('b', 2000) });
  apply(s, { t: 'session', session: session('a', 1000) });
  apply(s, { t: 'session', session: session('b', 3000, { solved: ['a'] }) });
  assert.deepEqual(s.sessions.map((x) => [x.id, x.ended]), [['a', 1000], ['b', 3000]]);
});

test('apply: only the newest KEEP sessions are kept', () => {
  const s = emptyState();
  for (let i = 0; i < KEEP + 5; i++) apply(s, { t: 'session', session: session(`s${i}`, 1000 + i) });
  assert.equal(s.sessions.length, KEEP);
  assert.equal(s.sessions[0].id, 's5');
});

test('apply copies what it is given', () => {
  const s = emptyState();
  const x = session('a', 1000);
  apply(s, { t: 'session', session: x });
  x.solved.push('later');
  assert.deepEqual(s.sessions[0].solved, []);
});

test('normalize drops what is not usable', () => {
  const n = normalize({
    solved: { a: { minutes: 2, extra: 1 }, b: null }, sessions: [session('s', 10), { id: 5 }, 'x', { id: 't' }],
    answers: { q: { text: 'x', correct: true }, r: { correct: true }, s: 'no' },
  });
  assert.deepEqual(Object.keys(n.solved), ['a', 'b']);
  assert.deepEqual(n.solved.a, { minutes: 2 });
  assert.equal(n.sessions.length, 1);
  assert.deepEqual(Object.keys(n.answers), ['q']);
  assert.deepEqual(normalize('garbage'), emptyState());
});

test('readLegacy reads one account and leaves cluster state alone', () => {
  const legacy = readLegacy(legacyStorage(), 7);
  assert.deepEqual(legacy.solved, { 'helm-01-a': { minutes: 4, score: '3 / 3 checks' }, 'kcna-02-b': {} });
  assert.equal(legacy.sessions.length, 1);
  assert.deepEqual(Object.keys(legacy.answers).sort(), ['kcna-02-b', 'kcna-03-c']);
  assert.deepEqual(readLegacy(new FakeStorage(), 7), emptyState());
  const broken = new FakeStorage();
  broken.setItem('solved:7', '{not json');
  broken.setItem('solved:7:sessions', '"x"');
  assert.deepEqual(readLegacy(broken, 7), emptyState());
});

test('first sign-in imports the old data once and removes the backup only after the server confirms', async () => {
  const storage = legacyStorage();
  const server = fakeServer();
  server.down = true;
  const offline = make(storage, server);
  assert.equal(await offline.load(user), false);
  // Offline: the old data is already there to use, and still stored exactly where it was.
  assert.deepEqual([...offline.solvedSet()].sort(), ['helm-01-a', 'kcna-02-b']);
  assert.equal(offline.sessions().length, 1);
  assert.ok(storage.getItem('solved:7') && storage.getItem('solved:7:quiz:/kcna/mobile'));
  assert.notEqual(storage.getItem('progress:7:imported'), 'done');

  server.down = false;
  const online = make(storage, server);
  assert.equal(await online.load(user), true);
  assert.equal(server.imports, 1);
  assert.deepEqual(server.solved['helm-01-a'], { minutes: 4, score: '3 / 3 checks' });
  assert.deepEqual(Object.keys(server.sessions), ['s1']);
  assert.equal(storage.getItem('progress:7:imported'), '"done"');
  const left = storage.keys().filter((k) => k.startsWith('solved:'));
  assert.deepEqual(left.sort(), ['solved:7:prepared', 'solved:8']); // old progress keys gone, the rest untouched

  // The next sign-in does not import again.
  const again = make(storage, server);
  await again.load(user);
  assert.equal(server.imports, 1);
});

test('an import the server refuses keeps the old keys and is not retried', async () => {
  const storage = legacyStorage();
  const server = fakeServer();
  server.status = 400;
  const p = make(storage, server);
  await p.load(user);
  assert.equal(storage.getItem('progress:7:imported'), '"rejected"');
  assert.ok(storage.getItem('solved:7'));
  server.log.length = 0;
  server.status = null;
  await make(storage, server).load(user);
  assert.ok(!server.log.some((l) => l.includes('/import')));
});

test('an empty browser has nothing to import', async () => {
  const server = fakeServer();
  const p = make(new FakeStorage(), server);
  await p.load(user);
  assert.ok(!server.log.some((l) => l.includes('/import')));
});

test('results survive clearing site data and signing in from another browser', async () => {
  const server = fakeServer();
  const first = make(new FakeStorage(), server);
  await first.load(user);
  first.markSolved('helm-01-a', { minutes: 6, score: '4 / 4 checks' });
  first.saveSession(session('s1', 9000, { solved: ['helm-01-a'] }));
  first.setAnswers(['kcna-01-a'], { 'kcna-01-a': { text: 'Pods', correct: true } });
  assert.equal(await first.flush(), true);
  assert.equal(first.pending(), 0);

  const second = make(new FakeStorage(), server); // another browser, or this one after clearing site data
  assert.equal(await second.load(user), true);
  assert.deepEqual([...second.solvedSet()], ['helm-01-a']);
  assert.deepEqual(second.resultOf('helm-01-a'), { minutes: 6, score: '4 / 4 checks' });
  assert.equal(second.resultOf('nothing'), null);
  assert.equal(second.sessions()[0].id, 's1');
  assert.deepEqual(second.answers(), { 'kcna-01-a': { text: 'Pods', correct: true } });
});

test('writes made while the API is unreachable are kept and sent later, in order', async () => {
  const storage = new FakeStorage();
  const server = fakeServer();
  await make(storage, server).load(user);
  server.down = true;
  const p = make(storage, server);
  await p.load(user);
  p.markSolved('a', { minutes: 1 });
  p.setAnswers(['q'], { q: { text: 'x', correct: false } });
  p.setAnswers(['q'], {}); // cleared again
  p.markSolved('b');
  assert.equal(await p.flush(), false);
  assert.equal(p.pending(), 4);
  assert.deepEqual([...p.solvedSet()], ['a', 'b']); // usable meanwhile

  // The page is reloaded while still offline: nothing is lost.
  const reloaded = make(storage, server);
  await reloaded.load(user);
  assert.equal(reloaded.pending(), 4);
  assert.deepEqual([...reloaded.solvedSet()], ['a', 'b']);

  server.down = false;
  server.log.length = 0;
  assert.equal(await reloaded.flush(), true);
  assert.deepEqual(server.log, [
    'PUT /api/progress/solved/a', 'PUT /api/progress/answers/q', 'POST /api/progress/answers/clear', 'PUT /api/progress/solved/b',
  ]);
  assert.deepEqual(Object.keys(server.solved), ['a', 'b']);
  assert.deepEqual(server.answers, {});
});

test('a pending write is applied over the server copy at sign-in', async () => {
  const storage = new FakeStorage();
  const server = fakeServer();
  server.solved.x = {};
  const p = make(storage, server);
  await p.load(user);
  server.down = true;
  p.markSolved('y');
  await p.flush();
  const reloaded = make(storage, server);
  server.down = false;
  server.status = 503; // reachable but failing: the cache and the outbox are what there is
  await reloaded.load(user);
  assert.deepEqual([...reloaded.solvedSet()].sort(), ['x', 'y']);
  server.status = null;
  await reloaded.flush();
  assert.ok('y' in server.solved);
});

test('a request the server will never accept does not block the ones behind it', async () => {
  const server = fakeServer();
  const p = make(new FakeStorage(), server);
  await p.load(user);
  p.markSolved('bad!');
  p.markSolved('good');
  assert.equal(await p.flush(), true);
  assert.equal(p.pending(), 0);
  assert.ok('good' in server.solved);
});

test('a server error or a signed-out session is retried, not dropped', async () => {
  const server = fakeServer();
  const p = make(new FakeStorage(), server);
  await p.load(user);
  p.markSolved('a');
  for (const status of [401, 429, 500]) {
    server.status = status;
    assert.equal(await p.flush(), false, String(status));
    assert.equal(p.pending(), 1);
  }
  server.status = null;
  assert.equal(await p.flush(), true);
});

test('a session that changes often is one queued request', async () => {
  const server = fakeServer();
  const p = make(new FakeStorage(), server);
  await p.load(user);
  server.down = true;
  for (let i = 1; i <= 5; i++) p.saveSession(session('s1', 1000 + i, { answered: Array.from({ length: i }, (_, n) => `q${n}`) }));
  p.saveSession(session('s2', 3000));
  assert.equal(p.pending(), 2);
  server.down = false;
  await p.flush();
  assert.equal(server.sessions.s1.answered.length, 5);
});

test('setAnswers sends only what changed', async () => {
  const server = fakeServer();
  const p = make(new FakeStorage(), server);
  await p.load(user);
  const ids = ['q1', 'q2', 'q3'];
  p.setAnswers(ids, { q1: { text: 'a', correct: true }, q2: { text: 'b', correct: false } });
  assert.equal(p.pending(), 2);
  p.setAnswers(ids, { q1: { text: 'a', correct: true }, q2: { text: 'b', correct: false } }); // nothing new
  assert.equal(p.pending(), 2);
  p.setAnswers(ids, { q1: { text: 'a', correct: true } }); // q2 removed ("Start over")
  assert.equal(p.pending(), 3);
  await p.flush();
  assert.deepEqual(Object.keys(server.answers), ['q1']);
  p.setAnswers(['q9'], {}); // outside this topic, not mentioned
  assert.equal(p.pending(), 0);
});

test('two accounts in one browser keep apart', async () => {
  const storage = new FakeStorage();
  const server = fakeServer();
  const a = make(storage, server);
  await a.load({ id: 1 });
  server.down = true;
  a.markSolved('mine');
  const b = make(storage, server);
  await b.load({ id: 2 });
  assert.deepEqual([...b.solvedSet()], []);
  assert.equal(b.pending(), 0);
});

test('a slow server does not hold sign-in longer than the wait', async () => {
  const never = () => new Promise(() => {});
  const p = createProgress({ storage: new FakeStorage(), fetch: never, timers: { set: (fn, ms) => setTimeout(fn, ms), clear: clearTimeout } });
  const started = Date.now();
  assert.equal(await p.load(user, { wait: 50 }), false);
  assert.ok(Date.now() - started < 1000);
});

// Browsers throw "Illegal invocation" when setTimeout is called as a method of another object; the
// default timers must work the way the app uses them.
test('the default timers work in an environment that checks `this`', async () => {
  const realSet = globalThis.setTimeout;
  globalThis.setTimeout = function (fn, ms) {
    if (this !== undefined && this !== globalThis) throw new TypeError('Illegal invocation');
    return realSet(fn, ms);
  };
  try {
    const server = fakeServer();
    const p = createProgress({ storage: new FakeStorage(), fetch: (u, i) => server.fetch(u, i) });
    assert.equal(await p.load(user), true);
    p.markSolved('a');
    assert.equal(await p.flush(), true);
  } finally {
    globalThis.setTimeout = realSet;
  }
});
