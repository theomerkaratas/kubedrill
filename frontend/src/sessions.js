// Study sessions, kept per account on the server (see progress.js).
//
// A session is one stretch of work in one topic (its scenarios, quiz or questions): it starts with
// the first question you open there and ends when you move to another topic, or after 30 minutes
// without an answer. It is saved with every answer, so there is nothing to close. An exam attempt
// (the CKA simulator, the timed KCSA exam) is one session when it is scored.
import { resultOf as storedResultOf, saveSession, savedAnswers, savedAttempts, sessionList } from './progress.js';

const IDLE = 30 * 60 * 1000;
let scope = null; // the topic that is open: { id, examKey, exam, area, topic, ids, total }
let active = null; // the saved session that new answers are added to
let since = 0; // when the first question of the open topic was opened
const newId = () => `${Date.now()}-${Math.random().toString(36).slice(2, 8)}`;

// A different account: forget the open topic.
export const resetSessions = () => { scope = active = null; };

// A question of a topic is open. Called on every route.
export function visitTopic(next) {
  if (scope?.id !== next.id) {
    scope = next;
    active = null;
    since = Date.now();
  } else if (active && Date.now() - active.ended > IDLE) {
    active = null;
    since = Date.now();
  }
}

// `solved` is true for a passed check or a correct answer, `answered` for any answer.
function touch(id, { solved = false, answered = false }) {
  if (!scope || !scope.ids.includes(id)) return;
  const now = Date.now();
  if (active && now - active.ended > IDLE) active = null;
  if (!active) {
    active = { id: newId(), examKey: scope.examKey, exam: scope.exam, area: scope.area, topic: scope.topic,
      total: scope.total, started: since || now, ended: now, solved: [], answered: [] };
  }
  if (solved && !active.solved.includes(id)) active.solved.push(id);
  if (answered && !active.answered.includes(id)) active.answered.push(id);
  active.ended = now;
  saveSession(active);
}
export const noteSolved = (id) => touch(id, { solved: true });
export const noteAnswer = (id) => touch(id, { answered: true });

// An exam attempt that was scored.
export function addExam({ examKey, exam, topic, solved, total, minutes, passed }) {
  const now = Date.now();
  saveSession({ id: newId(), examKey, exam, area: 'Exam', topic, total, solvedCount: solved, minutes, passed,
    started: now - minutes * 60000, ended: now, solved: [], answered: [] });
}

const countOf = (s) => s.solvedCount ?? s.solved.length;
const minutesOf = (s) => s.minutes ?? Math.max(1, Math.round((s.ended - s.started) / 60000));

// Newest first. A filter is { examKey, area, topic }, each part optional.
export function sessions(filter = {}) {
  return sessionList()
    .filter((s) => (!filter.examKey || s.examKey === filter.examKey) && (!filter.area || s.area === filter.area)
      && (!filter.topic || s.topic === filter.topic))
    .sort((a, b) => b.ended - a.ended);
}

function el(tag, className, text) {
  const node = document.createElement(tag);
  if (className) node.className = className;
  if (text != null) node.textContent = text;
  return node;
}

function when(t) {
  const d = new Date(t);
  const time = d.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });
  const today = new Date();
  if (d.toDateString() === today.toDateString()) return `Today ${time}`;
  today.setDate(today.getDate() - 1);
  if (d.toDateString() === today.toDateString()) return `Yesterday ${time}`;
  return `${d.toLocaleDateString([], { day: 'numeric', month: 'short', year: d.getFullYear() === today.getFullYear() ? undefined : 'numeric' })} ${time}`;
}

// What was achieved in a finished scenario or question: { minutes, score }, or null. It is saved
// together with the solved mark, by markSolved in questions.js.
export const resultOf = (id) => storedResultOf(id);
// What was tried in the questions `ids`, for the Review view (review.js): [{ id, at, passed, ok?, total? }].
// This is the only place Review reads from. It is the answers to multiple-choice questions and the
// checks of hands-on ones that did not pass. A wrong answer has no time of its own; it is the end of the
// newest session that answered it (0 if none did).
export function attempts(ids) {
  const saved = savedAnswers(ids);
  const last = {};
  for (const s of sessionList()) {
    for (const id of s.answered ?? []) if (id in saved && !(last[id] >= s.ended)) last[id] = s.ended;
  }
  const failed = Object.entries(savedAttempts(ids)).map(([id, a]) => ({ id, at: a.at, passed: false, ok: a.ok, total: a.total }));
  return [...failed, ...Object.entries(saved).map(([id, a]) => ({ id, at: last[id] ?? 0, passed: Boolean(a.correct) }))];
}
// The newest scored attempt of an exam, or of one of its simulators.
export const lastAttempt = (examKey, topic) => sessions({ examKey, area: 'Exam', topic })[0] ?? null;
export const describeAttempt = (s) => `${countOf(s)} / ${s.total} correct · ${minutesOf(s)} min · ${s.passed ? 'Passed' : 'Not passed'}`;

// The Sessions button in the top bar lists the sessions that are open right now, and what
// the lab cluster that runs them is using. Finished sessions are not listed.
const memory = (bytes) => (bytes >= 1024 ** 3 ? `${(bytes / 1024 ** 3).toFixed(1)} GB` : `${Math.round(bytes / 1024 ** 2)} MB`);

// What the lab cluster uses, as "x.x CPU · N MB", or null when it can't be read.
export async function usage() {
  try {
    const res = await fetch('/api/env/usage', { cache: 'no-store' });
    if (!res.ok) return null;
    const { cpu, memory: bytes } = await res.json();
    if (!Number.isFinite(cpu) || !Number.isFinite(bytes)) return null;
    return `${cpu.toFixed(1)} CPU · ${memory(bytes)}`;
  } catch { return null; }
}

let timer = null;
async function render() {
  const list = document.getElementById('history-list');
  const open = scope && (!active || Date.now() - active.ended <= IDLE) ? scope : null;
  document.getElementById('history-empty').hidden = Boolean(open);
  if (!open) return list.replaceChildren();
  const li = el('li', 'session');
  const text = el('span', 'session-text');
  const meta = el('span', 'session-meta', 'CPU and RAM: loading...');
  text.append(el('span', 'session-title', `${open.exam} · ${open.area} · ${open.topic}`), meta);
  li.append(text, el('span', 'session-when', `since ${when(since)}`));
  list.replaceChildren(li);
  const used = await usage();
  meta.textContent = used ?? 'CPU and RAM: not available';
  if (document.getElementById('history').matches(':popover-open')) timer = setTimeout(render, 5000);
}

export function initSessions() {
  document.getElementById('history').addEventListener('toggle', (e) => {
    clearTimeout(timer);
    if (e.newState === 'open') render();
  });
}
