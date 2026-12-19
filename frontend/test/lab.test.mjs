import test from 'node:test';
import assert from 'node:assert/strict';
import { labNodes, needsFullLab, setLabNodes } from '../src/lab.js';

test('only a single-node lab marks the scenarios which need the worker', () => {
  const drain = { needs: ['worker'] };
  assert.equal(needsFullLab(drain), false); // two nodes until the backend says otherwise
  assert.equal(setLabNodes(1), true);
  assert.equal(labNodes(), 1);
  assert.equal(needsFullLab(drain), true);
  assert.equal(needsFullLab({}), false);
  assert.equal(needsFullLab({ needs: [] }), false);
  assert.equal(setLabNodes(1), false);
  assert.equal(setLabNodes(undefined), true); // an older backend: two nodes
  assert.equal(needsFullLab(drain), false);
});
