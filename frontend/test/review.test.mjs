import test from 'node:test';
import assert from 'node:assert/strict';

import { ago, clampCount, kindOf, pick, select } from '../src/review.js';
import { createProgress, useProgress } from '../src/progress.js';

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
const { attempts } = await import('../src/sessions.js');

test('kindOf tells a failure from a partial pass and a pass', () => {
  assert.equal(kindOf({ passed: true }), null);
  assert.equal(kindOf({ passed: false }), 'failed');
  assert.equal(kindOf({ passed: false, ok: 0, total: 4 }), 'failed');
  assert.equal(kindOf({ passed: false, ok: 3, total: 4 }), 'partial');
});

test('select lists failures newest first and drops passes', () => {
  const list = select([
    { id: 'a', at: 10, passed: false },
    { id: 'b', at: 30, passed: false, ok: 1, total: 2 },
    { id: 'c', at: 20, passed: true },
    { id: 'd', at: 20, passed: false },
  ]);
  assert.deepEqual(list.map((e) => [e.id, e.kind]), [['b', 'partial'], ['d', 'failed'], ['a', 'failed']]);
});

test('only the latest attempt of a question counts', () => {
  assert.deepEqual(select([{ id: 'a', at: 5, passed: false }, { id: 'a', at: 9, passed: true }]), []);
  assert.deepEqual(select([{ id: 'a', at: 9, passed: false }, { id: 'a', at: 5, passed: true }]).map((e) => e.id), ['a']);
});

test('a question that has been solved since is not listed', () => {
  assert.deepEqual(select([{ id: 'a', at: 5, passed: false }], new Set(['a'])), []);
});

test('nothing to review is an empty list', () => {
  assert.deepEqual(select([]), []);
});

test('pick takes the newest n, between 1 and 20', () => {
  const entries = Array.from({ length: 30 }, (_, i) => ({ id: `q${i}` }));
  assert.equal(pick(entries, 3).length, 3);
  assert.equal(pick(entries, 3)[0].id, 'q0');
  assert.equal(pick(entries, 99).length, 20);
  assert.equal(pick(entries, 0).length, 1);
  assert.equal(pick(entries.slice(0, 2), 10).length, 2);
  assert.equal(clampCount('abc'), 5);
  assert.equal(clampCount('4.9'), 4);
});

test('ago reads naturally', () => {
  const now = 10 * 86400000;
  assert.equal(ago(0, now), '');
  assert.equal(ago(now - 20000, now), 'just now');
  assert.equal(ago(now - 5 * 60000, now), '5 min ago');
  assert.equal(ago(now - 3 * 3600000, now), '3 h ago');
  assert.equal(ago(now - 86400000, now), 'yesterday');
  assert.equal(ago(now - 4 * 86400000, now), '4 days ago');
});

test('failures come from the saved answers, and a pass removes one', async () => {
  store.clear();
  const p = createProgress({ storage, fetch: offline, timers: { set: () => 0, clear: () => {} } });
  useProgress(p);
  await p.load({ id: 'u' });
  p.saveSession({ id: 's1', started: 1, ended: 100, solved: [], answered: ['q1'] });
  p.saveSession({ id: 's2', started: 1, ended: 200, solved: [], answered: ['q2', 'q3'] });
  p.setAnswers(['q1', 'q2', 'q3'], { q1: { text: 'A', correct: false }, q2: { text: 'B', correct: true }, q3: { text: 'C', correct: false } });
  let review = select(attempts(['q1', 'q2', 'q3', 'q4']), p.solvedSet());
  assert.deepEqual(review.map((e) => e.id), ['q3', 'q1'], 'wrong answers, newest first');
  // Answering q3 again, rightly, takes it out.
  p.setAnswers(['q3'], { q3: { text: 'D', correct: true } });
  p.markSolved('q3', { minutes: 1, score: '1 / 1 correct' });
  review = select(attempts(['q1', 'q2', 'q3']), p.solvedSet());
  assert.deepEqual(review.map((e) => e.id), ['q1']);
  p.markSolved('q1', {});
  assert.deepEqual(select(attempts(['q1']), p.solvedSet()), []);
});

async function fresh(id = 'u') {
  store.clear();
  const p = createProgress({ storage, fetch: offline, timers: { set: () => 0, clear: () => {} } });
  useProgress(p);
  await p.load({ id });
  return p;
}

test('a failed check is saved, and listed with how much of it passed', async () => {
  const p = await fresh();
  p.saveAttempt('lab-01-a', { at: 50, ok: 1, total: 4 });
  p.saveAttempt('lab-02-b', { at: 60, ok: 0, total: 0 });
  const review = select(attempts(['lab-01-a', 'lab-02-b', 'lab-03-c']), p.solvedSet());
  assert.deepEqual(review.map((e) => [e.id, e.kind, e.ok, e.total]), [['lab-02-b', 'failed', 0, 0], ['lab-01-a', 'partial', 1, 4]]);
});

test('the newest failed check wins, and passing removes the question', async () => {
  const p = await fresh();
  p.saveAttempt('lab-01-a', { at: 50, ok: 1, total: 4 });
  p.saveAttempt('lab-01-a', { at: 40, ok: 0, total: 4 }); // older: ignored
  assert.equal(p.attempts()['lab-01-a'].ok, 1);
  p.saveAttempt('lab-01-a', { at: 70, ok: 3, total: 4 });
  assert.equal(p.attempts()['lab-01-a'].ok, 3);
  p.markSolved('lab-01-a', { minutes: 2, score: '4 / 4 checks passed' });
  assert.deepEqual(select(attempts(['lab-01-a']), p.solvedSet()), []);
});

test('nonsense attempts are dropped, and ok never exceeds total', async () => {
  const p = await fresh();
  p.saveAttempt('lab-01-a', { at: 'x', ok: 1, total: 2 });
  p.saveAttempt('lab-02-b', { at: 5, ok: 9, total: 2 });
  assert.deepEqual(Object.keys(p.attempts()), ['lab-02-b']);
  assert.equal(p.attempts()['lab-02-b'].ok, 2);
});

test('failed checks follow a renamed question', async () => {
  const p = await fresh();
  p.saveAttempt('lab-01-old', { at: 50, ok: 1, total: 2 });
  p.setAliases({ 'lab-01-old': 'lab-01-new' });
  assert.deepEqual(Object.keys(p.attempts()), ['lab-01-new']);
});

test('failed checks are sent to the server, and come back from it', async () => {
  store.clear();
  const sent = [];
  const fetch = async (url, init) => {
    sent.push([init.method, url, init.body]);
    if (url.endsWith('/all')) return { ok: true, json: async () => ({ attempts: { 'lab-01-a': { at: 9, ok: 1, total: 3 }, bad: { at: 'x' } } }) };
    return { ok: true, status: 204 };
  };
  const p = createProgress({ storage, fetch, timers: { set: () => 0, clear: () => {} } });
  await p.load({ id: 'u' });
  assert.deepEqual(p.attempts(), { 'lab-01-a': { at: 9, ok: 1, total: 3 } });
  p.saveAttempt('lab-02-b', { at: 10, ok: 0, total: 2 });
  await p.flush();
  assert.deepEqual(sent.find(([m]) => m === 'PUT'), ['PUT', '/api/progress/attempts/lab-02-b', '{"at":10,"ok":0,"total":2}']);
});
