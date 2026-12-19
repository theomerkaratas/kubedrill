import test from 'node:test';
import assert from 'node:assert/strict';

import { cleanAliases, oldIdsOf, renamedPaths, resolveId } from '../src/aliases.js';
import { createProgress } from '../src/progress.js';

const store = new Map();
const storage = {
  get length() { return store.size; },
  key: (i) => [...store.keys()][i] ?? null,
  getItem: (k) => store.get(k) ?? null,
  setItem: (k, v) => store.set(k, String(v)),
  removeItem: (k) => store.delete(k),
};
const offline = async () => { throw new TypeError('network'); };
async function signIn() {
  store.clear();
  const p = createProgress({ storage, fetch: offline, timers: { set: () => 0, clear: () => {} } });
  await p.load({ id: 'u' });
  return p;
}

test('cleanAliases keeps one hop of strings and drops chains, cycles and self-aliases', () => {
  assert.deepEqual(cleanAliases({ 'a-01-x': 'a-01-y' }), { 'a-01-x': 'a-01-y' });
  assert.deepEqual(cleanAliases({ 'a-01-x': 'a-01-y', 'a-01-y': 'a-01-z' }), { 'a-01-y': 'a-01-z' });
  assert.deepEqual(cleanAliases({ 'a-01-x': 'a-01-y', 'a-01-y': 'a-01-x' }), {});
  assert.deepEqual(cleanAliases({ 'a-01-x': 'a-01-x', 'a-01-y': 3 }), {});
  for (const nothing of [undefined, null, [], 'x', 3]) assert.deepEqual(cleanAliases(nothing), {});
  assert.equal(resolveId({}, 'constructor'), 'constructor');
});

test('oldIdsOf lists every old id of a question', () => {
  assert.deepEqual(oldIdsOf({ 'a-01-x': 'a-01-z', 'a-02-y': 'a-01-z' }).get('a-01-z'), ['a-01-x', 'a-02-y']);
});

test('a renamed question keeps its saved result', async () => {
  const p = await signIn();
  p.markSolved('pods-01-old', { minutes: 7, score: '4 / 4' });
  p.markSolved('pods-02-other', { minutes: 2 });
  assert.equal(p.resultOf('pods-01-new'), null, 'before the rename is known');
  p.setAliases({ 'pods-01-old': 'pods-01-new' });
  assert.deepEqual(p.resultOf('pods-01-new'), { minutes: 7, score: '4 / 4' });
  assert.deepEqual(p.resultOf('pods-01-old'), { minutes: 7, score: '4 / 4' }, 'an old id still asked for');
  assert.deepEqual([...p.solvedSet()].sort(), ['pods-01-new', 'pods-02-other']);
  // New work is saved under the new id and wins over the old one.
  p.markSolved('pods-01-new', { minutes: 3, score: '4 / 4' });
  assert.deepEqual(p.resultOf('pods-01-new'), { minutes: 3, score: '4 / 4' });
});

test('a pack without aliases changes nothing', async () => {
  const p = await signIn();
  p.markSolved('pods-01-old', { minutes: 7 });
  p.setAliases(undefined);
  assert.deepEqual([...p.solvedSet()], ['pods-01-old']);
});

test('history lists a renamed question by its current id, once', async () => {
  const p = await signIn();
  p.saveSession({ id: 's1', ended: 5, started: 1, solved: ['pods-01-old', 'pods-01-new', 'pods-02-other'], answered: ['pods-01-old'] });
  p.setAliases({ 'pods-01-old': 'pods-01-new' });
  const [s] = p.sessions();
  assert.deepEqual(s.solved, ['pods-01-new', 'pods-02-other']);
  assert.deepEqual(s.answered, ['pods-01-new']);
});

test('quiz answers follow a rename, and "start over" removes the old ones too', async () => {
  const p = await signIn();
  p.setAnswers(['q-01-old'], { 'q-01-old': { text: 'B', correct: true } });
  p.setAliases({ 'q-01-old': 'q-01-new' });
  assert.deepEqual(p.answers(), { 'q-01-new': { text: 'B', correct: true } });
  p.setAnswers(['q-01-new'], { 'q-01-new': { text: 'C', correct: false } });
  assert.deepEqual(p.answers(), { 'q-01-new': { text: 'C', correct: false } });
  p.setAnswers(['q-01-new'], {});
  assert.deepEqual(p.answers(), {});
});

test('the old URL of a renamed question opens it', () => {
  // pods-03-old became pods-02-new: /cka/scenarios/pods/3 used to be it, /pods/2 is it now.
  const questions = [{ id: 'pods-02-new', type: undefined, path: '/cka/scenarios/pods/2' },
    { id: 'pods-01-a', path: '/cka/scenarios/pods/1' }];
  const groups = [{ key: 'pods', quiz: false, path: '/cka/scenarios/pods' }, { key: 'pods', quiz: true, path: '/cka/questions/pods' },
    { key: 'rbac', quiz: false, path: '/cka/scenarios/rbac' }];
  const map = renamedPaths({ 'pods-03-old': 'pods-02-new', 'gone-01-x': 'pods-01-a', 'pods-04-y': 'missing-01-z' },
    groups, (id) => questions.find((q) => q.id === id));
  assert.equal(map.get('/cka/scenarios/pods/3'), '/cka/scenarios/pods/2');
  assert.equal(map.has('/cka/questions/pods/3'), false, 'a topic of questions is another topic');
  assert.equal(map.size, 1, 'no topic left for the old name, or no such target');
});
