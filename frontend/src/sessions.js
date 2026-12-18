// Study sessions, kept per account in this browser.
//
// A session is one stretch of work in one topic (its scenarios, quiz or questions): it starts with
// the first question you open there and ends when you move to another topic, or after 30 minutes
// without an answer. It is saved with every answer, so there is nothing to close. An exam attempt
// (the CKA simulator, the timed KCSA exam) is one session when it is scored.
const IDLE = 30 * 60 * 1000;
const KEEP = 500;
let storageKey = 'sessions';
let scope = null; // the topic that is open: { id, examKey, exam, area, topic, ids, total }
let active = null; // the saved session that new answers are added to
let since = 0; // when the first question of the open topic was opened
const newId = () => `${Date.now()}-${Math.random().toString(36).slice(2, 8)}`;

export const setSessionsKey = (key) => { storageKey = key; scope = active = null; };

function read() {
  try { return JSON.parse(localStorage.getItem(storageKey)) ?? []; } catch { return []; }
}
function write(list) {
  try { localStorage.setItem(storageKey, JSON.stringify(list.slice(-KEEP))); } catch {}
}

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
  const list = read();
  if (active && now - active.ended > IDLE) active = null;
  if (!active) {
    active = { id: newId(), examKey: scope.examKey, exam: scope.exam, area: scope.area, topic: scope.topic,
      total: scope.total, started: since || now, ended: now, solved: [], answered: [] };
    list.push(active);
  } else if (!list.some((s) => s.id === active.id)) {
    list.push(active);
  }
  if (solved && !active.solved.includes(id)) active.solved.push(id);
  if (answered && !active.answered.includes(id)) active.answered.push(id);
  active.ended = now;
  write(list.map((s) => (s.id === active.id ? active : s)));
}
export const noteSolved = (id) => touch(id, { solved: true });
export const noteAnswer = (id) => touch(id, { answered: true });

// An exam attempt that was scored.
export function addExam({ examKey, exam, topic, solved, total, minutes, passed }) {
  const now = Date.now();
  const list = read();
  list.push({ id: newId(), examKey, exam, area: 'Exam', topic, total, solvedCount: solved, minutes, passed,
    started: now - minutes * 60000, ended: now, solved: [], answered: [] });
  write(list);
}

const countOf = (s) => s.solvedCount ?? s.solved.length;
const minutesOf = (s) => s.minutes ?? Math.max(1, Math.round((s.ended - s.started) / 60000));

// Newest first. A filter is { examKey, area, topic }, each part optional.
export function sessions(filter = {}) {
  return read()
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

function result(s) {
  if (s.area === 'Exam') return `${countOf(s)} / ${s.total} correct · ${minutesOf(s)} min · ${s.passed ? 'Passed' : 'Not passed'}`;
  const solved = s.area === 'Scenarios' ? `${countOf(s)} solved` : `${countOf(s)} correct`;
  return `${solved}${s.area === 'Scenarios' || s.answered.length === countOf(s) ? '' : ` of ${s.answered.length} answered`} · ${minutesOf(s)} min`;
}

function line(s, withTopic) {
  const li = el('li', 'session');
  const text = el('span', 'session-text');
  text.append(el('span', 'session-title', withTopic ? `${s.exam} · ${s.area} · ${s.topic}` : result(s)),
    el('span', 'session-meta', withTopic ? result(s) : when(s.ended)));
  li.append(text);
  if (withTopic) li.append(el('span', 'session-when', when(s.ended)));
  return li;
}

const history = () => document.getElementById('history');

function openHistory() {
  const all = sessions();
  const list = document.getElementById('history-list');
  list.replaceChildren(...all.map((s) => line(s, true)));
  document.getElementById('history-empty').hidden = all.length > 0;
  history().showPopover();
}

// The last sessions of a page, with a button for all of them. A filter picks which ones.
export function sessionsPanel(filter) {
  const mine = sessions(filter);
  const box = el('section', 'sessions');
  const head = el('div', 'sessions-head');
  head.append(el('h3', 'menu-section', 'Sessions'));
  if (sessions().length) {
    const all = el('button', 'sessions-all', 'All sessions');
    all.type = 'button';
    all.onclick = openHistory;
    head.append(all);
  }
  box.append(head);
  if (!mine.length) {
    box.append(el('p', 'sessions-empty', 'No sessions here yet. Solve a question to start one.'));
    return box;
  }
  const [last, ...earlier] = mine;
  const lastBox = el('div', 'session-last');
  lastBox.append(el('span', 'session-kicker', 'Last session'), el('strong', '', result(last)), el('span', 'session-meta', when(last.ended)));
  box.append(lastBox);
  if (earlier.length) {
    const list = el('ul', 'sessions-list');
    list.append(...earlier.slice(0, 4).map((s) => line(s, false)));
    box.append(el('span', 'session-kicker', 'Before that'), list);
  }
  return box;
}
