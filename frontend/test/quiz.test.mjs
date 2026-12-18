import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readdirSync, readFileSync } from 'node:fs';
import { isMobileDevice } from '../src/device.js';
import { weekdays, weekSchedule } from '../src/schedule.js';

const questions = new URL('../../questions/', import.meta.url);
const exams = ['cka', 'ckad', 'sc104', 'pca', 'kcsa', 'kcna'];
// SC104, PCA and KCSA have 40 questions a topic, so their schedule is 8 weeks.
const counts = { sc104: 40, pca: 40, kcsa: 40 };
const perTopicOf = (exam) => counts[exam] ?? 30;
const read = (exam) => JSON.parse(readFileSync(new URL(`${exam}/quiz.json`, questions), 'utf8')).topics;
// Topic folders are `<exam>-<slug>` (CKA keeps its scenarios in a `scenarios` folder).
const folders = (exam) => (exam === 'cka'
  ? readdirSync(new URL('cka/scenarios/', questions))
  : readdirSync(new URL(`${exam}/`, questions)).filter((d) => d.startsWith(`${exam}-`)).map((d) => d.slice(exam.length + 1)))
  .filter((d) => !d.startsWith('.')).sort();

test('phones and tablets are mobile, desktops are not', () => {
  const is = (userAgent, maxTouchPoints = 0) => isMobileDevice({ userAgent, maxTouchPoints });
  assert.ok(is('Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X) Mobile/15E148', 5));
  assert.ok(is('Mozilla/5.0 (Linux; Android 15; Pixel 9) Chrome/130 Mobile Safari/537.36', 5));
  assert.ok(is('Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) Version/18.0 Safari/605.1.15', 5), 'iPadOS');
  assert.ok(!is('Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) Chrome/130 Safari/537.36'));
  assert.ok(!is('Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130 Safari/537.36', 10), 'touch laptop');
});

for (const exam of exams) {
  const perTopic = perTopicOf(exam);
  test(`${exam}: every topic has quiz questions`, () => {
    assert.deepEqual(read(exam).map((t) => t.slug).sort(), folders(exam));
  });

  test(`${exam}: ${perTopic} well-formed, distinct quiz questions per topic`, () => {
    for (const topic of read(exam)) {
      assert.equal(topic.questions.length, perTopic, topic.slug);
      assert.ok(topic.questions.some((q) => !q.code), topic.slug);
      assert.equal(new Set(topic.questions.map((q) => q.text)).size, perTopic, `${topic.slug}: duplicate questions`);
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

for (const exam of exams) {
  const perTopic = perTopicOf(exam);
  test(`the ${exam} schedule is ${perTopic / 5} weeks of Monday to Friday, one question per topic a day`, () => {
    const topics = read(exam).map((t) => ({ items: t.questions.map((_, n) => `${t.slug}/${n}`) }));
    const days = weekSchedule(topics);
    const weeks = Array.from({ length: perTopic / 5 }, (_, w) => w + 1);
    assert.deepEqual(days.map((d) => `${d.week} ${d.day}`), weeks.flatMap((w) => weekdays.map((d) => `${w} ${d}`)));
    for (const d of days) {
      assert.equal(new Set(d.items.map((id) => id.split('/')[0])).size, topics.length, `${d.week} ${d.day}`);
    }
    assert.equal(new Set(days.flatMap((d) => d.items)).size, topics.length * perTopic);
  });
}
