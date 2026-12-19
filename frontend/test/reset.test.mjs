import test from 'node:test';
import assert from 'node:assert/strict';
import { afterReset } from '../src/reset.js';

test('an accepted reset makes the page forget the old cluster', () => {
  let forgot = 0;
  assert.equal(afterReset({ ok: true }, () => { forgot++; }), true);
  assert.equal(forgot, 1);
});

test('a refused reset, or an answer that is not one, leaves the page as it was', () => {
  let forgot = 0;
  const forget = () => { forgot++; };
  assert.equal(afterReset({ ok: false, output: 'The environment is busy' }, forget), false);
  assert.equal(afterReset(null, forget), false);
  assert.equal(afterReset(undefined, forget), false);
  assert.equal(afterReset({}, forget), false);
  assert.equal(forgot, 0);
});
