// An exam simulator is one timed sitting. It opens on an info screen, starts only after
// the candidate confirms, can be paused, and is scored when it is ended or the time is up.
import { currentQuestion, onQuestionChange, onScenarioStart, openQuestion, userKey, forgetPreparedOf, refreshSimNav } from './questions.js';
import { addExam } from './sessions.js';
import { prepareExam, scoreExam, cancelExamJob, offerExamRetry } from './environment.js';

const DURATION = 2 * 60 * 60 * 1000;
const PASSING = 66;
const $ = (id) => document.getElementById(id);

let category = null;
// What the overlay shows when the saved status alone doesn't say: confirm-start,
// preparing, confirm-end, scoring, review. null means "whatever the status implies".
let view = null;
let note = '';
let token = 0;

const key = (c) => userKey(`exam:${c.items[0].id}`);
function load(c) {
  try { return JSON.parse(localStorage.getItem(key(c))); } catch { return null; }
}
function save(c, session) {
  try {
    if (session) localStorage.setItem(key(c), JSON.stringify(session));
    else localStorage.removeItem(key(c));
  } catch {}
}
const elapsedOf = (s) => s.elapsed + (s.status === 'running' ? Date.now() - s.startedAt : 0);

// Milliseconds left on the clock of the open exam, for the timer in the top bar.
export function examRemaining() {
  if (!category) return DURATION;
  const s = load(category);
  return s ? Math.max(0, DURATION - elapsedOf(s)) : DURATION;
}

function el(tag, className, text) {
  const node = document.createElement(tag);
  if (className) node.className = className;
  if (text != null) node.textContent = text;
  return node;
}

function button(text, onClick, primary = false) {
  const b = el('button', primary ? 'primary' : '', text);
  b.onclick = onClick;
  return b;
}

function show(next, message = '') {
  view = next;
  note = message;
  render();
}

function card(title, parts, buttons) {
  const box = el('div', 'intro-card exam-card');
  box.append(el('p', 'intro-kicker', `${category.exam.label} · ${category.label}`), el('h1', '', title), ...parts);
  if (note) box.append(el('p', 'exam-note', note));
  const actions = el('div', 'exam-actions');
  actions.append(...buttons);
  box.append(actions);
  return box;
}

function list(lines) {
  const ul = el('ul');
  ul.append(...lines.map((line) => el('li', '', line)));
  return ul;
}

async function start() {
  const c = category;
  const mine = ++token;
  show('preparing', 'Waiting for the environment...');
  const failed = await prepareExam(c, (text) => {
    if (mine !== token) return;
    note = text;
    const p = $('exam-gate').querySelector('.exam-note');
    if (p) p.textContent = text;
  });
  if (mine !== token || !failed) return;
  save(c, { status: 'running', elapsed: 0, startedAt: Date.now() });
  show(null, failed.length ? `Setup failed for question ${failed.join(', ')}. Open it and press "Try again".` : '');
}

function pause() {
  const s = load(category);
  if (s?.status !== 'running') return;
  save(category, { status: 'paused', elapsed: elapsedOf(s) });
  show(null);
}

function resume() {
  const s = load(category);
  if (s?.status !== 'paused') return;
  save(category, { status: 'running', elapsed: s.elapsed, startedAt: Date.now() });
  show(null);
}

async function end() {
  const c = category;
  const s = load(c);
  if (!s) return;
  const elapsed = Math.min(DURATION, elapsedOf(s));
  save(c, { status: 'ended', elapsed });
  const mine = ++token;
  show('scoring', 'Waiting for the environment...');
  const results = await scoreExam(c, (text) => {
    if (mine !== token) return;
    note = text;
    const p = $('exam-gate').querySelector('.exam-note');
    if (p) p.textContent = text;
  });
  if (mine !== token || !results) return;
  save(c, { status: 'ended', elapsed, results: results.map((r) => r.passed), parts: results.map((r) => [r.ok, r.total]) });
  const correct = results.filter((r) => r.passed).length;
  addExam({ examKey: c.exam.key, exam: c.exam.label, topic: `Simulator ${c.label.replace(/^.*\s/, '')}`, solved: correct,
    total: results.length, minutes: Math.max(1, Math.round(elapsed / 60000)), passed: Math.round((100 * correct) / results.length) >= PASSING });
  refreshSimNav();
  show(null);
}

function newAttempt() {
  forgetPreparedOf(category.items);
  save(category, null);
  show('confirm-start');
}

function exitLink() {
  const a = el('a', 'action', 'Back to the exam list');
  a.href = category.exam.examPath;
  return a;
}

function gate(s) {
  const n = category.items.length;
  const status = s?.status;
  if (view === 'preparing') {
    return card('Preparing your exam', [el('p', '', `All ${n} tasks are being set up in the cluster. This takes a few minutes. The clock starts when everything is ready.`)],
      [button('Cancel', () => { token++; cancelExamJob(); show(null); })]);
  }
  if (view === 'scoring') {
    return card('Scoring your exam', [el('p', '', 'The clock has stopped. Every task is being checked against the cluster.')], []);
  }
  if (!s && view === 'confirm-start') {
    return card('Start the exam now?', [el('p', '', `Once the environment is ready, the 2-hour clock starts. Make sure you have the time and won't be interrupted.`)],
      [button('Start the exam', start, true), button('Not yet', () => show(null))]);
  }
  if (!s) {
    return card('Before you begin', [
      list([
        `${n} hands-on tasks, solved in the terminal`,
        '2 hours on the clock, shown in the top bar',
        `${PASSING}% is needed to pass (${Math.ceil((n * PASSING) / 100)} of ${n} tasks)`,
        'The real CKA weights its topics: troubleshooting 30%, cluster architecture 25%, services and networking 20%, workloads and scheduling 15%, storage 10%',
        'Do the tasks in any order. Flag the hard ones and come back to them',
        'Hints, solutions and "Check answer" are hidden until you end the exam',
        'You can pause the clock at any time, or end early to get your score',
        'In the real exam the kubernetes.io documentation is allowed, nothing else',
      ]),
    ], [button('Are you ready?', () => show('confirm-start'), true), exitLink()]);
  }
  if (status === 'paused') {
    return card('Exam paused', [el('p', '', 'The clock is stopped and the tasks are hidden until you resume.')],
      [button('Resume', resume, true), button('End exam', () => show('confirm-end')), exitLink()]);
  }
  if (status === 'ended' && view !== 'review') {
    if (!s.results) {
      return card('Exam ended', [el('p', '', 'This attempt has not been scored yet.')], [button('Score it now', end, true), button('New attempt', newAttempt), exitLink()]);
    }
    const correct = s.results.filter(Boolean).length;
    const percent = Math.round((100 * correct) / n);
    const passed = percent >= PASSING;
    // Partial credit: every requirement of every task, passed or not, as a share of all of them.
    const all = (s.parts ?? []).reduce((n, p) => n + p[1], 0);
    const minutes = Math.round(s.elapsed / 60000);
    const items = el('div', 'score-list');
    items.append(...category.items.map((q, i) => {
      const part = s.parts?.[i];
      const partial = !s.results[i] && part?.[1] ? ` (${part[0]}/${part[1]} requirements)` : '';
      const b = button(`${s.results[i] ? '✓' : '✗'} Question ${i + 1}: ${q.name}${partial}`, () => {
        show('review');
        openQuestion(q);
      });
      b.className = s.results[i] ? 'ok' : 'bad';
      return b;
    }));
    return card(passed ? 'Passed' : 'Not passed', [
      el('p', `exam-score ${passed ? 'ok' : 'bad'}`, `${correct} / ${n} tasks · ${percent}%`),
      el('p', '', `Pass mark ${PASSING}% · time used ${minutes} min. Open a task to see its checks and solution.`),
      ...(all ? [el('p', '', `Requirements met, with partial credit: ${s.results.reduce((n, ok, i) => n + (ok ? s.parts[i][1] : s.parts[i][0]), 0)} of ${all} (${Math.round((100 * s.results.reduce((n, ok, i) => n + (ok ? s.parts[i][1] : s.parts[i][0]), 0)) / all)}%)`)] : []),
      items,
    ], [button('Review the tasks', () => show('review'), true), button('New attempt', newAttempt), exitLink()]);
  }
  return null;
}

function render() {
  const box = $('exam-gate');
  if (!category) {
    delete document.body.dataset.exam;
    box.replaceChildren();
    return;
  }
  const s = load(category);
  let content;
  if (view === 'confirm-end' && s && s.status !== 'ended') {
    content = card('End the exam?', [el('p', '', 'The clock stops and all tasks are scored. You cannot resume this attempt.')],
      [button('End and score', end, true), button('Keep going', () => show(null))]);
  } else {
    content = gate(s);
  }
  document.body.dataset.exam = content ? 'gate' : s.status;
  box.replaceChildren(...(content ? [content] : []));
  $('workspace').inert = Boolean(content);
  if (content) document.activeElement?.blur();
  if (!content && s.status === 'running') offerExamRetry();
  const status = $('sim-status');
  status.hidden = !(note && !content);
  status.textContent = content ? '' : note;
}

export function initExam() {
  onQuestionChange((q, sameExam) => {
    if (!sameExam) {
      token++;
      view = null;
      note = '';
    }
    category = q?.category.sim ? q.category : null;
    if (!category) render();
  });
  // After the task is on screen, so the overlay has the last word on what is reachable.
  onScenarioStart((q) => { if (q.category.sim) render(); });
  $('exam-pause').onclick = pause;
  $('exam-end').onclick = () => show('confirm-end');
  $('exam-results').onclick = () => show(null);
  setInterval(() => {
    if (category && currentQuestion() && load(category)?.status === 'running' && examRemaining() <= 0) end();
  }, 1000);
}
