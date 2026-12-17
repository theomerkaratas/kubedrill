import { currentQuestion, markPrepared, markSolved, forgetPrepared, wasPrepared, onQuestionChange, onScenarioStart, solvedActions } from './questions.js';
import { reconnectTerminals } from './terminals.js';
import { describeStatus } from './prep.js';
import { copyText } from './clipboard.js';

const $ = (id) => document.getElementById(id);
const labels = { starting: 'Starting', ready: 'Ready', preparing: 'Preparing', stopping: 'Stopping', stopped: 'Stopped', error: 'Error', offline: 'Offline' };
// While a scenario or an exam is open, this tab holds a lease on the cluster. Without
// any lease the backend stops the cluster; an expired lease covers a closed tab.
const LEASE_RENEW = 20000;
const lease = Array.from(crypto.getRandomValues(new Uint8Array(12)), (b) => b.toString(16).padStart(2, '0')).join('');
let holding = false;

function renew() {
  if (holding) fetch(`/api/env/lease/${lease}`, { method: 'POST' }).catch(() => {});
}

function hold(wanted) {
  if (wanted === holding) return;
  holding = wanted;
  if (wanted) return renew();
  fetch(`/api/env/release/${lease}`, { method: 'POST', keepalive: true }).catch(() => {});
}

function initLease() {
  setInterval(renew, LEASE_RENEW);
  document.addEventListener('visibilitychange', () => { if (!document.hidden) renew(); });
  addEventListener('online', renew);
  addEventListener('pageshow', renew);
  // Best effort only: if this never arrives, the lease expires on the server.
  addEventListener('pagehide', () => {
    if (holding) navigator.sendBeacon(`/api/env/release/${lease}`);
  });
}
let state = 'offline';
let busy = false;
// Bumped on navigation, so a slow answer for one scenario is never shown in another.
let visit = 0;
// The scenario was started and its setup has to run as soon as the environment is free.
let wantsPrepare = false;
// The simulator whose questions are being prepared or scored, if any.
let examJob = null;

const hooks = { prepared: [], solved: [], reset: [] };
export const onPrepared = (fn) => hooks.prepared.push(fn);
export const onSolved = (fn) => hooks.solved.push(fn);
export const onClusterReset = (fn) => hooks.reset.push(fn);
const emit = (name, id) => hooks[name].forEach((fn) => fn(id));

const sleep = (ms) => new Promise((resolve) => setTimeout(resolve, ms));

export function cancelExamJob() {
  examJob = null;
  updateButtons();
}

// An exam is one sitting: every question is set up before the clock starts, so that
// switching between them is instant and no later setup touches work already done.
// Resolves to the numbers of the questions whose setup failed, or null if cancelled.
export async function prepareExam(category, progress) {
  const todo = category.items.filter((q) => !wasPrepared(q.id));
  const job = examJob = {};
  updateButtons();
  const failed = [];
  for (const q of todo) {
    const n = category.items.indexOf(q) + 1;
    for (;;) {
      if (examJob !== job) return null;
      if (state === 'ready' && !busy) {
        progress(`Preparing question ${n} of ${category.items.length}...`);
        busy = true;
        updateButtons();
        let res = null;
        let body = null;
        try {
          res = await fetch(`/api/env/prepare/${q.id}`, { method: 'POST' });
          body = await res.json();
        } catch { /* retried below */ }
        busy = false;
        updateButtons();
        if (body?.ok) { markPrepared(q.id); break; }
        if (res && body && res.status !== 409) { failed.push(n); break; }
      } else {
        progress(`Waiting for the environment (${labels[state] ?? state})...`);
      }
      await sleep(1500);
    }
  }
  if (examJob !== job) return null;
  examJob = null;
  updateButtons();
  return failed;
}

// Resolves to one boolean per question, or null if cancelled.
export async function scoreExam(category, progress) {
  const job = examJob = {};
  updateButtons();
  while (state !== 'ready' || busy) {
    progress(`Waiting for the environment (${labels[state] ?? state})...`);
    await sleep(1500);
    if (examJob !== job) return null;
  }
  busy = true;
  updateButtons();
  const results = [];
  try {
    for (const [i, q] of category.items.entries()) {
      progress(`Scoring question ${i + 1} of ${category.items.length}...`);
      let passed = false;
      try {
        const res = await fetch(`/api/check/${q.id}`, { method: 'POST' });
        passed = Boolean((await res.json()).passed);
      } catch { /* counts as not solved */ }
      if (examJob !== job) return null;
      if (passed) markSolved(q.id);
      results.push(passed);
    }
  } finally {
    busy = false;
    if (examJob === job) examJob = null;
    updateButtons();
  }
  return results;
}

function updateButtons() {
  const idle = state === 'ready' && !busy;

  $('prepare').disabled = $('check').disabled = !idle || !currentQuestion();
  $('reset-cluster').disabled = busy || Boolean(examJob) || !['ready', 'stopped', 'error'].includes(state);
}

function prepare() {
  wantsPrepare = false;
  action(`/api/env/prepare/${currentQuestion().id}`, 'Preparing the environment...', (r, status) => {
    if (r.ok) {
      markPrepared(currentQuestion().id);
      emit('prepared', currentQuestion().id);
      return showResult('ok', 'Environment is ready for this question');
    }
    // Another setup or a reset got there first: try again once it is done.
    if (status === 409) return queuePrepare();
    showResult('bad', 'Setup failed', [], r.output);
  });
}

function queuePrepare() {
  wantsPrepare = true;
  state = 'preparing'; // until the next poll says otherwise
  updateButtons();
  showResult('pending', 'Waiting for the environment...');
}

function prepareIfWanted() {
  if (wantsPrepare && state === 'ready' && !busy && currentQuestion()) prepare();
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

function renderDetails(status) {
  const { title, rows, note } = describeStatus(status);
  $('env-details-title').textContent = title;
  $('env-details-rows').replaceChildren(...rows.flatMap(([term, value]) => {
    const dt = document.createElement('dt');
    const dd = document.createElement('dd');
    dt.textContent = term;
    dd.textContent = value;
    return [dt, dd];
  }));
  $('env-details-note').textContent = note;
  renderLog(status.log ?? []);
}

let shownLog = '';
let logText = '';
function renderLog(steps) {
  const signature = JSON.stringify(steps);
  if (signature === shownLog) return;
  const list = $('env-details-log');
  // Replacing the lines would drop a selection the reader is about to copy.
  const selection = getSelection();
  if (!selection.isCollapsed && list.contains(selection.anchorNode)) return;
  shownLog = signature;
  const clock = (at) => new Date(at).toLocaleTimeString('en-GB');
  logText = steps.map(({ at, text }) => `${clock(at)} ${text}`).join('\n');
  $('env-details-copy').hidden = !steps.length;
  // Follow new steps, unless the reader scrolled up to look at older ones.
  const follow = list.scrollHeight - list.scrollTop - list.clientHeight < 8;
  list.replaceChildren(...steps.map(({ at, text }) => {
    const li = document.createElement('li');
    const time = document.createElement('time');
    const label = document.createElement('span');
    time.textContent = clock(at);
    label.textContent = text;
    li.append(time, label);
    return li;
  }));
  if (follow) list.scrollTop = list.scrollHeight;
}

async function poll() {
  let next = { state: 'offline', detail: '' };
  try {
    // With a timeout: a request that hangs would otherwise freeze the badge on its last state.
    const res = await fetch('/api/env/status', { cache: 'no-store', signal: AbortSignal.timeout(10000) });
    // The session ended (expired, or signed out in another tab): back to sign in.
    if (res.status === 401) return location.reload();
    if (res.ok) next = await res.json();
  } catch { /* stays offline */ }
  if (next.state === 'ready' && !['ready', 'preparing'].includes(state)) reconnectTerminals();
  state = next.state;
  const badge = $('env-status');
  badge.className = `status ${state}`;
  badge.textContent = state === 'starting' && next.detail ? next.detail : labels[state] ?? state;
  renderDetails(next);
  updateButtons();
  prepareIfWanted();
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
    if (startedIn === visit) render(body, res.status);
  } catch (err) {
    if (startedIn === visit) showResult('bad', 'Request failed', [], String(err));
  } finally {
    busy = false;
    updateButtons();
    prepareIfWanted();
  }
}

export function initEnvironment() {
  initLease();
  onQuestionChange((q, sameExam) => {
    hold(Boolean(q) && q.type !== 'quiz');
    visit++;
    wantsPrepare = false;
    $('result').hidden = true;
    if (!sameExam) examJob = null;
    updateButtons();
  });
  onScenarioStart((q) => {
    // An exam prepares all of its questions itself, once the candidate starts it.
    if (q.category.sim) return;
    wantsPrepare = true;
    if (state === 'ready' && !busy) prepare();
    else showResult('pending', 'Waiting for the environment...');
  });
  $('prepare').onclick = prepare;
  $('check').onclick = () => {
    const { id } = currentQuestion();
    action(`/api/check/${id}`, 'Checking your answer...', (r) => {
      if (r.passed) {
        markSolved(id);
        emit('solved', id);
      }
      showResult(r.passed ? 'ok' : 'bad', r.passed ? 'Correct!' : 'Not correct yet', r.checks, r.error);
      if (r.passed) {
        $('result').append(solvedActions());
        $('result').scrollTop = $('result').scrollHeight;
      }
    });
  };
  $('reset-cluster').onclick = () => {
    if (!confirm('Delete the lab cluster and create a fresh one? Everything you did in it will be lost.')) return;
    forgetPrepared();
    emit('reset');
    action('/api/env/reset', 'Resetting the cluster...',
      (r) => (r.ok ? showResult('pending', 'The cluster is being recreated. This takes a minute or two.') : showResult('bad', 'Reset failed', [], r.output)));
  };
  let copied;
  $('env-details-copy').onclick = async (e) => {
    const button = e.currentTarget;
    try {
      await copyText(logText);
      button.textContent = 'Copied';
    } catch {
      button.textContent = 'Could not copy';
    }
    clearTimeout(copied);
    copied = setTimeout(() => { button.textContent = 'Copy logs'; }, 1500);
  };
  // A hidden list has no height, so it can only be scrolled to its newest step once it opens.
  $('env-details').addEventListener('toggle', (e) => {
    const list = $('env-details-log');
    if (e.newState === 'open') list.scrollTop = list.scrollHeight;
  });
  poll();
}
