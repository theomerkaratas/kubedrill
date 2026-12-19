import { marked } from 'marked';
import DOMPurify from 'dompurify';
import { app, router, startListeners } from './state.js';
import { content, el, showMessage } from './dom.js';
import { flagged, solved, toggleFlag } from './store.js';

// A hands-on question: its intro and task text, the task of an exam simulator and its navigation.

export function startTask() {
  setStage('task');
  startListeners.forEach((fn) => fn(app.current));
}

// Runs the open scenario again from its task: a new setup and a new clock.
export function restartScenario() {
  if (app.current) startTask();
}

export async function loadText(q) {
  const mine = ++app.request;
  content.replaceChildren();
  try {
    const res = await fetch(q.file, { cache: 'no-store' });
    if (!res.ok) throw new Error(`HTTP ${res.status}`);
    const md = await res.text();
    if (mine !== app.request) return;
    content.innerHTML = DOMPurify.sanitize(marked.parse(md));
    content.scrollTop = 0;
  } catch (err) {
    if (mine === app.request) showMessage('Could not load this question', `${q.file}: ${err.message}`);
  }
}

// Every scenario opens on an intro of what it covers; "Next" reveals the task.
export function setStage(stage) {
  document.body.dataset.stage = stage;
  document.getElementById('workspace').inert = stage === 'intro';
}

export async function loadIntro(q) {
  const mine = app.request;
  const c = q.category;
  const body = document.getElementById('intro-body');
  body.replaceChildren();
  document.getElementById('intro-kicker').textContent = `${c.exam.label} · ${c.label} · Scenario ${c.items.indexOf(q) + 1} of ${c.items.length}`;
  document.getElementById('intro-title').textContent = q.name;
  document.getElementById('intro-next').onclick = startTask;
  setStage('intro');
  try {
    const res = await fetch(q.file.replace(/question\.md$/, 'intro.md'), { cache: 'no-store' });
    if (!res.ok) throw new Error(`HTTP ${res.status}`);
    const md = await res.text();
    if (mine === app.request) body.innerHTML = DOMPurify.sanitize(marked.parse(md));
  } catch {
    // A scenario without an intro opens on its task.
    if (mine === app.request) startTask();
  }
}

// Shown under a correct answer.
export function solvedActions() {
  const box = el('div', 'result-actions');
  const items = app.current.category.items;
  const next = items[items.indexOf(app.current) + 1];
  if (next) {
    const a = el('a', 'action primary', 'Next →');
    a.href = next.path;
    a.title = next.name;
    box.append(a);
  }
  const exit = el('a', 'action', 'Exit to main menu');
  exit.href = '/menu';
  box.append(exit);
  return box;
}

// Exam simulators: jump between the tasks of the exam.
export function renderSimNav(q) {
  document.getElementById('sim-title').textContent = `${q.category.exam.label} Simulator ${q.category.label.replace(/^.*\s/, '')}`;
  const flags = flagged();
  const flag = document.getElementById('flag');
  flag.setAttribute('aria-pressed', String(flags.has(q.id)));
  flag.textContent = flags.has(q.id) ? '⚑ Flagged' : '⚑ Flag this';
  flag.onclick = () => {
    toggleFlag(q.id);
    renderSimNav(q);
  };
  const items = q.category.items;
  const i = items.indexOf(q);
  const link = (to, text, label) => {
    const a = el(to ? 'a' : 'span', 'action sim-step', text);
    if (to) a.href = to.path;
    a.setAttribute('aria-label', label);
    return a;
  };
  const select = el('select');
  const done = solved();
  select.append(...items.map((item, n) => {
    const o = el('option', '', `Question ${n + 1}${flags.has(item.id) ? ' ⚑' : ''}${done.has(item.id) ? '  ✓' : ''}`);
    o.value = item.path;
    o.selected = item === q;
    return o;
  }));
  select.onchange = () => {
    history.pushState(null, '', select.value);
    router.route();
  };
  select.setAttribute('aria-label', 'Question');
  document.getElementById('sim-nav').replaceChildren(select);
  // Previous and Next sit around "Flag this", where the hand is after finishing a task.
  const actions = flag.parentElement;
  actions.querySelectorAll('.sim-step').forEach((step) => step.remove());
  actions.prepend(link(items[i - 1], '←', 'Previous question'));
  actions.append(link(items[i + 1], 'Next →', 'Next question'));
}

export function refreshSimNav() {
  if (app.current?.category.sim) renderSimNav(app.current);
}
