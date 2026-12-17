import { test } from 'node:test';
import assert from 'node:assert/strict';
import { existsSync, readdirSync, readFileSync } from 'node:fs';
import { isMobileDevice } from '../src/device.js';

const questions = new URL('../../questions/', import.meta.url);
const exams = ['cka', 'ckad'].filter((e) => existsSync(new URL(`${e}/mobile.json`, questions)));
const read = (exam) => JSON.parse(readFileSync(new URL(`${exam}/mobile.json`, questions), 'utf8')).topics;

test('phones and tablets are mobile, desktops are not', () => {
  const is = (userAgent, maxTouchPoints = 0) => isMobileDevice({ userAgent, maxTouchPoints });
  assert.ok(is('Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X) Mobile/15E148', 5));
  assert.ok(is('Mozilla/5.0 (Linux; Android 15; Pixel 9) Chrome/130 Mobile Safari/537.36', 5));
  assert.ok(is('Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) Version/18.0 Safari/605.1.15', 5), 'iPadOS');
  assert.ok(!is('Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) Chrome/130 Safari/537.36'));
  assert.ok(!is('Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130 Safari/537.36', 10), 'touch laptop');
});

test('every CKA scenario topic has mobile questions', () => {
  const topics = readdirSync(new URL('cka/scenarios/', questions)).filter((d) => !d.startsWith('.')).sort();
  assert.deepEqual(read('cka').map((t) => t.slug).sort(), topics);
});

for (const exam of exams) {
  test(`${exam}: 10 well-formed mobile questions per topic, of both kinds`, () => {
    for (const topic of read(exam)) {
      assert.equal(topic.questions.length, 10, topic.slug);
      assert.ok(topic.questions.some((q) => q.code) && topic.questions.some((q) => !q.code), topic.slug);
      topic.questions.forEach((q, n) => {
        const where = `${topic.slug} #${n + 1}`;
        assert.ok(q.text && q.why, where);
        assert.equal(q.options.length, 4, where);
        assert.equal(new Set(q.options).size, 4, `${where}: duplicate options`);
        assert.ok(q.options.every((o) => o && !o.includes('\n')), `${where}: options are one line`);
        assert.ok(Number.isInteger(q.answer) && q.answer >= 0 && q.answer < 4, where);
        if (q.code) assert.equal(q.code.split('____').length, 2, `${where}: exactly one blank`);
      });
    }
  });
}
