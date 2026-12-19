import test from 'node:test';
import assert from 'node:assert/strict';

import { createProgress, useProgress } from '../src/progress.js';

// Sessions are kept by progress.js: here on an in-memory storage, with the API unreachable.
const store = new Map();
const storage = {
  get length() { return store.size; },
  key: (i) => [...store.keys()][i] ?? null,
  getItem: (k) => store.get(k) ?? null,
  setItem: (k, v) => store.set(k, String(v)),
  removeItem: (k) => store.delete(k),
};
globalThis.localStorage = storage;
const offline = async () => { throw new TypeError('network'); };
async function signIn(id) {
  const p = createProgress({ storage, fetch: offline, timers: { set: () => 0, clear: () => {} } });
  useProgress(p);
  await p.load({ id });
  resetSessions();
}
const { usage, resetSessions, visitTopic, noteSolved, noteAnswer, addExam, sessions } = await import('../src/sessions.js');

const topic = (id, ids) => ({ id, examKey: 'cka', exam: 'CKA', area: 'Scenarios', topic: id, ids, total: ids.length });
let now = Date.UTC(2026, 11, 18, 12, 0);
const realNow = Date.now;
const at = (minutes) => { Date.now = () => now + minutes * 60000; };
test.beforeEach(async () => { store.clear(); await signIn('test'); at(0); });
test.after(() => { Date.now = realNow; });

test('a session counts what was solved in a topic, and its minutes', () => {
  visitTopic(topic('helm', ['a', 'b', 'c']));
  at(4); noteSolved('a');
  at(11); noteSolved('b');
  const [s] = sessions();
  assert.equal(s.solved.length, 2);
  assert.equal(Math.round((s.ended - s.started) / 60000), 11);
});

test('nothing is saved until something is solved or answered', () => {
  visitTopic(topic('helm', ['a']));
  assert.equal(sessions().length, 0);
});

test('solving a question twice counts once, and other topics are ignored', () => {
  visitTopic(topic('helm', ['a', 'b']));
  noteSolved('a'); noteSolved('a'); noteSolved('zzz');
  assert.equal(sessions()[0].solved.length, 1);
});

test('moving to another topic starts a new session', () => {
  visitTopic(topic('helm', ['a'])); at(2); noteSolved('a');
  visitTopic(topic('rbac', ['x'])); at(5); noteSolved('x');
  assert.deepEqual(sessions().map((s) => s.topic), ['rbac', 'helm']);
});

test('a pause of more than 30 minutes starts a new session in the same topic', () => {
  visitTopic(topic('helm', ['a', 'b'])); at(3); noteSolved('a');
  at(50); visitTopic(topic('helm', ['a', 'b'])); noteSolved('b');
  assert.equal(sessions().length, 2);
  assert.equal(sessions()[0].solved.length, 1);
});

test('quiz answers count as answered, and correct ones as solved', () => {
  visitTopic({ ...topic('iam', ['q1', 'q2']), area: 'Questions' });
  noteAnswer('q1'); noteSolved('q1'); noteAnswer('q2');
  const [s] = sessions();
  assert.equal(s.answered.length, 2);
  assert.equal(s.solved.length, 1);
});

test('an exam attempt is one session, and filters pick sessions', () => {
  addExam({ examKey: 'cka', exam: 'CKA', topic: 'Simulator A', solved: 11, total: 17, minutes: 84, passed: false });
  visitTopic(topic('helm', ['a'])); noteSolved('a');
  assert.equal(sessions({ area: 'Exam' }).length, 1);
  assert.equal(sessions({ examKey: 'cka', area: 'Scenarios' }).length, 1);
  assert.equal(sessions({ examKey: 'kcsa' }).length, 0);
});

test('sessions of two accounts are kept apart', async () => {
  visitTopic(topic('helm', ['a'])); noteSolved('a');
  await signIn('other');
  assert.equal(sessions().length, 0);
  await signIn('test');
  assert.equal(sessions().length, 1);
});

const answers = (reply) => { globalThis.fetch = async (url) => { answers.url = url; return reply(); }; };
const ok = (body, status = 200) => ({ ok: status < 400, status, json: async () => body });

test('usage shows the CPU and memory the env service reports', async () => {
  answers(() => ok({ cpu: 1.26, memory: 1610612736 }));
  assert.equal(await usage(), '1.3 CPU · 1.5 GB');
  assert.equal(answers.url, '/api/env/usage');
  answers(() => ok({ cpu: 0.04, memory: 734003200 }));
  assert.equal(await usage(), '0.0 CPU · 700 MB');
});

test('usage is silent when the lab cannot say', async () => {
  answers(() => ok({ error: 'No usage to report' }, 503));
  assert.equal(await usage(), null);
  answers(() => { throw new TypeError('network'); });
  assert.equal(await usage(), null);
  answers(() => ok({ cpu: 'x' }));
  assert.equal(await usage(), null);
});
