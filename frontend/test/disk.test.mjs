import test from 'node:test';
import assert from 'node:assert/strict';
import { CONFIRM, cleanUp, describeCleanup, describeDisk } from '../src/disk.js';

test('the disk line says what the lab uses and whether there is anything to clean', () => {
  assert.deepEqual(describeDisk({ total: 1_410_000_000, unusedImages: 2, stoppedContainers: 1 }),
    { text: 'Disk: 1.4 GB · 3 unused to remove', canClean: true });
  assert.deepEqual(describeDisk({ total: 700_000_000, unusedImages: 0, stoppedContainers: 0 }),
    { text: 'Disk: 700 MB · nothing to clean up', canClean: false });
  assert.deepEqual(describeDisk(null), { text: 'Disk: not available', canClean: false });
});

test('cleanup asks first, and does nothing if the answer is no', async () => {
  let asked = null;
  let called = false;
  const out = await cleanUp({ confirmFn: (t) => { asked = t; return false; }, fetchFn: async () => { called = true; } });
  assert.equal(out, null);
  assert.equal(called, false);
  assert.match(asked, /cluster and its node image stay/);
  assert.equal(asked, CONFIRM);
});

test('cleanup reports what happened', async () => {
  const reply = (status, body) => async (url, init) => {
    assert.equal(url, '/api/env/cleanup');
    assert.equal(init.method, 'POST');
    return { status, json: async () => body };
  };
  const yes = () => true;
  assert.match(await cleanUp({ confirmFn: yes, fetchFn: reply(200, { ok: true, removedImages: 2, removedContainers: 1, freed: 340_000_000 }) }),
    /removed 2 images and 1 containers, freed 340 MB/);
  assert.match(await cleanUp({ confirmFn: yes, fetchFn: reply(409, { ok: false }) }), /busy/);
  assert.match(describeCleanup(500, { ok: false, output: 'boom' }), /failed: boom/);
  assert.match(await cleanUp({ confirmFn: yes, fetchFn: async () => { throw new TypeError('x'); } }), /no answer/);
});
