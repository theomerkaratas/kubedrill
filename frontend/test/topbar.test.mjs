// node --test frontend/test/*.test.mjs
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { describeStatus } from '../src/prep.js';

test('a regular scenario shows track, category and title', () => {
  const d = describeStatus({ state: 'preparing', elapsed: 75, job: { id: 'helm-02-x', track: 'CKA', category: 'Helm', title: 'Roll back', exam: null } });
  assert.equal(d.title, 'Preparing a scenario');
  assert.deepEqual(d.rows, [['Track', 'CKA'], ['Category', 'Helm'], ['Scenario', 'Roll back'], ['Running for', '1m 15s']]);
});

test('an exam shows its name, question number, total and task', () => {
  const d = describeStatus({ state: 'preparing', elapsed: 9, job: { id: 'x', title: 'Second task', exam: { name: 'Exam Simulator #10', number: 2, total: 17 } } });
  assert.deepEqual(d.rows, [['Exam', 'Exam Simulator #10'], ['Question', '2 of 17'], ['Task', 'Second task'], ['Running for', '9s']]);
});

test('a job the backend cannot describe falls back to its id', () => {
  const d = describeStatus({ state: 'preparing', job: { id: 'mystery-1-x' } });
  assert.equal(d.title, 'Preparing');
  assert.deepEqual(d.rows, []);
  assert.match(d.note, /mystery-1-x/);
});

test('missing job details are not guessed', () => {
  assert.match(describeStatus({ state: 'preparing' }).note, /not available/);
});

test('a finished job is no longer shown', () => {
  const d = describeStatus({ state: 'ready', detail: '', job: { title: 'stale' } });
  assert.deepEqual(d, { title: 'Nothing is being prepared', rows: [], note: '' });
});

test('other phases show the phase', () => {
  assert.equal(describeStatus({ state: 'starting', detail: 'Installing terminal tools' }).note, 'Installing terminal tools');
  assert.equal(describeStatus({ state: 'stopped' }).title, 'The cluster is stopped');
  assert.equal(describeStatus(undefined).title, 'No answer from the environment');
});

const html = readFileSync(new URL('../index.html', import.meta.url), 'utf8');
const menu = html.match(/<nav[^>]*id="creator-menu"[^>]*>([\s\S]*?)<\/nav>/);

test('the Creator button opens a dismissible popover', () => {
  assert.match(html, /<button type="button" id="creator" popovertarget="creator-menu">Creator<\/button>/);
  assert.match(menu[0], /<nav[^>]* popover[ >]/);
  assert.doesNotMatch(menu[0], /popover="manual"/); // auto popovers close on Escape and outside clicks
});

test('the Creator menu has the three links, opening safely in a new tab', () => {
  const links = [...menu[1].matchAll(/<a href="([^"]+)" target="_blank" rel="noopener noreferrer">([^<]+)<\/a>/g)].map((m) => [m[2], m[1]]);
  assert.deepEqual(links, [
    ['Resume', 'https://theomerkaratas.github.io/resume/'],
    ['LinkedIn', 'https://www.linkedin.com/in/theomerkaratas/'],
    ['GitHub', 'https://github.com/theomerkaratas'],
  ]);
});

test('the badge says how many nodes the lab has', () => {
  assert.deepEqual(describeStatus({ state: 'ready', nodes: 1 }).rows.map(([k]) => k), ['Nodes']);
  assert.match(describeStatus({ state: 'ready', nodes: 1 }).rows[0][1], /single-node/);
  assert.match(describeStatus({ state: 'ready', nodes: 2 }).rows[0][1], /worker/);
  assert.deepEqual(describeStatus({ state: 'ready' }).rows, []); // an older backend says nothing
});
