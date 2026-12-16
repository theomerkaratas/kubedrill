import { currentQuestion, markSolved, onQuestionChange, solvedActions } from './questions.js';
import { reconnectTerminals } from './terminals.js';

const $ = (id) => document.getElementById(id);
const labels = { starting: 'Starting', ready: 'Ready', preparing: 'Preparing', error: 'Error', offline: 'Offline' };
let state = 'offline';
let busy = false;
// Bumped on navigation, so a slow answer for one scenario is never shown in another.
let visit = 0;

function updateButtons() {
  const idle = state === 'ready' && !busy;
  $('prepare').disabled = $('check').disabled = !idle || !currentQuestion();
  $('reset-cluster').disabled = busy || !['ready', 'error'].includes(state);
}

function showResult(kind, title, lines = [], output = '') {
  const box = $('result');
  box.hidden = false;
  box.className = `result ${kind}`;
  const heading = document.createElement('strong');
  heading.textContent = title;
  const list = document.createElement('ul');
  list.append(...lines.map((c) => {
    const li = document.createElement('li');
    li.className = c.ok ? 'ok' : 'bad';
    li.textContent = `${c.ok ? '✓' : '✗'} ${c.message}`;
    return li;
  }));
  box.replaceChildren(heading, list);
  if (output) {
    const pre = document.createElement('pre');
    pre.textContent = output;
    box.append(pre);
  }
}

async function poll() {
  let next = { state: 'offline', detail: '' };
  try {
    const res = await fetch('/api/env/status', { cache: 'no-store' });
    // The session ended (expired, or signed out in another tab): back to sign in.
    if (res.status === 401) return location.reload();
    if (res.ok) next = await res.json();
  } catch { /* stays offline */ }
  if (next.state === 'ready' && !['ready', 'preparing'].includes(state)) reconnectTerminals();
  state = next.state;
  const badge = $('env-status');
  badge.className = `status ${state}`;
  badge.textContent = state === 'starting' && next.detail ? next.detail : labels[state] ?? state;
  badge.title = next.detail || '';
  updateButtons();
  setTimeout(poll, 2500);
}

async function action(url, pending, render) {
  const startedIn = visit;
  busy = true;
  updateButtons();
  showResult('pending', pending);
  try {
    const res = await fetch(url, { method: 'POST' });
    const body = await res.json();
    if (startedIn === visit) render(body);
  } catch (err) {
    if (startedIn === visit) showResult('bad', 'Request failed', [], String(err));
  } finally {
    busy = false;
    updateButtons();
  }
}

export function initEnvironment() {
  onQuestionChange(() => {
    visit++;
    $('result').hidden = true;
    updateButtons();
  });
  $('prepare').onclick = () => action(
    `/api/env/prepare/${currentQuestion().id}`, 'Preparing the environment...',
    (r) => (r.ok ? showResult('ok', 'Environment is ready for this question') : showResult('bad', 'Setup failed', [], r.output)),
  );
  $('check').onclick = () => {
    const { id } = currentQuestion();
    action(`/api/check/${id}`, 'Checking your answer...', (r) => {
      if (r.passed) markSolved(id);
      showResult(r.passed ? 'ok' : 'bad', r.passed ? 'Correct!' : 'Not correct yet', r.checks, r.error);
      if (r.passed) {
        $('result').append(solvedActions());
        $('result').scrollTop = $('result').scrollHeight;
      }
    });
  };
  $('reset-cluster').onclick = () => {
    if (!confirm('Delete the lab cluster and create a fresh one? Everything you did in it will be lost.')) return;
    action('/api/env/reset', 'Resetting the cluster...',
      (r) => (r.ok ? showResult('pending', 'The cluster is being recreated. This takes a minute or two.') : showResult('bad', 'Reset failed', [], r.output)));
  };
  poll();
}
