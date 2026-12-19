import test from 'node:test';
import assert from 'node:assert/strict';
import { tooManyMessage, waitText } from '../src/ratelimit.js';

test('waitText rounds up to whole minutes', () => {
  for (const [input, want] of [
    ['1', '1 second'], ['59', '59 seconds'], ['60', '1 minute'], ['61', '2 minutes'], ['900', '15 minutes'],
    [null, ''], ['', ''], ['abc', ''], ['0', ''], ['-5', ''],
  ]) assert.equal(waitText(input), want, String(input));
});

test('tooManyMessage names the wait, or falls back', () => {
  assert.equal(tooManyMessage('840'), 'Too many attempts. Try again in 14 minutes.');
  assert.equal(tooManyMessage(null), 'Too many attempts. Wait a moment and try again.');
});
