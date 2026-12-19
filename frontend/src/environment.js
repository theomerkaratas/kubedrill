import { currentQuestion, markPrepared, markSolved, recordFailure, forgetPrepared, wasPrepared, onQuestionChange, onScenarioStart, solvedActions } from './questions.js';
import { lockTerminals, reconnectTerminals, unlockTerminals } from './terminals.js';
import { afterReset } from './reset.js';
import { hold, initLease, setInScenario } from './lease.js';
import { scoreOf, showResult } from './env-result.js';
import { isLive, openStream, shownLogText, showStatus } from './env-status.js';
import { copyText } from './clipboard.js';

const $ = (id) => document.getElementById(id);
const labels = { starting: 'Starting', ready: 'Ready', preparing: 'Preparing', warming: 'Warming up', stopping: 'Stopping', stopped: 'Stopped', error: 'Error', offline: 'Offline' };
let state = 'offline';
// The question whose setup the backend is running right now, if any.
let jobId = null;
// The open scenario's setup has finished, so its terminal and its check are available.
let scenarioReady = false;
// When the environment of the open scenario became ready: the clock of its completion time.
let readyAt = 0;
// The setup request in flight. Coming back to its scenario waits for it again.
let inflight = null;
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
  const ready = await prepareTogether(todo, job, progress);
  for (const q of todo) {
    if (ready.has(q.id)) continue;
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

// First the questions the backend can set up several at a time. Resolves to the ids that
// are done. Whatever is left, or all of them if this fails, is prepared one by one.
async function prepareTogether(todo, job, progress) {
  while (todo.length > 1 && examJob === job) {
    if (state === 'ready' && !busy) {
      progress('Preparing several questions at once...');
      busy = true;
      updateButtons();
      let res = null;
      let body = null;
      try {
        res = await fetch('/api/env/prepare-parallel', {
          method: 'POST', headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({ ids: todo.map((q) => q.id) }),
        });
        body = await res.json();
      } catch { /* decided below */ }
      busy = false;
      updateButtons();
      if (res?.status !== 409) {
        const done = new Set(body?.ok ? body.done : []);
        done.forEach(markPrepared);
        return done;
      }
    } else {
      progress(`Waiting for the environment (${labels[state] ?? state})...`);
    }
    await sleep(1500);
  }
  return new Set();
}

// Resolves to one { passed, ok, total } per question (requirements done), or null if cancelled.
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
      let part = null;
      let ran = false; // the check ran, whatever it said
      try {
        const res = await fetch(`/api/check/${q.id}`, { method: 'POST' });
        const body = await res.json();
        passed = Boolean(body.passed);
        ran = Array.isArray(body.checks) && !body.error;
        part = scoreOf(body.checks);
      } catch { /* counts as not solved */ }
      if (examJob !== job) return null;
      if (passed) markSolved(q.id);
      else if (ran) recordFailure(q.id, part);
      results.push({ passed, ok: part?.ok ?? 0, total: part?.total ?? 0 });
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

  const q = currentQuestion();
  $('check').disabled = !idle || !q || (!q.category.sim && !scenarioReady);
  $('reset-cluster').disabled = busy || Boolean(examJob) || !['ready', 'stopped', 'error'].includes(state);
}

async function prepare() {
  const { id } = currentQuestion();
  const startedIn = visit;
  wantsPrepare = false;
  if (inflight?.id !== id) {
    inflight = { id, promise: fetch(`/api/env/prepare/${id}`, { method: 'POST' })
      .then(async (res) => ({ status: res.status, body: await res.json() })) };
  }
  const job = inflight;
  busy = true;
  updateButtons();
  showResult('pending', 'Preparing the environment...');
  let answer = null;
  let error = '';
  try {
    answer = await job.promise;
  } catch (err) {
    error = String(err);
  }
  if (inflight === job) {
    inflight = null;
    busy = false;
  }
  updateButtons();
  if (startedIn !== visit) return prepareIfWanted();
  if (answer?.body.ok) {
    markPrepared(id);
    scenarioReady = true;
    readyAt = Date.now();
    state = 'ready'; // until the next poll says otherwise
    unlockTerminals();
    updateButtons();
    emit('prepared', id);
    return showResult('ok', 'Environment is ready for this question');
  }
  // Another setup or a reset got there first: try again once it is done.
  if (answer?.status === 409) return queuePrepare();
  showResult('bad', answer ? 'Setup failed' : 'Request failed', [], answer ? answer.body.output : error);
  addRetry();
}

function addRetry() {
  const button = document.createElement('button');
  button.type = 'button';
  button.className = 'result-retry';
  button.textContent = 'Try again';
  button.onclick = () => {
    wantsPrepare = true;
    showResult('pending', 'Waiting for the environment...');
    prepareIfWanted();
  };
  $('result').append(button);
}

// A task of a running exam whose setup failed when the exam was started.
export function offerExamRetry() {
  const q = currentQuestion();
  if (!q?.category.sim || wasPrepared(q.id) || busy || examJob || wantsPrepare) return;
  showResult('bad', 'This task could not be set up');
  addRetry();
}

function queuePrepare() {
  wantsPrepare = true;
  state = 'preparing'; // until the next poll says otherwise
  jobId = null;
  updateButtons();
  showResult('pending', 'Waiting for the environment...');
}

function prepareIfWanted() {
  const q = currentQuestion();
  if (!wantsPrepare || !q) return;
  const joinable = inflight?.id === q.id;
  if (joinable || (!busy && (state === 'ready' || (state === 'preparing' && jobId === q.id)))) prepare();
}

// Requirements are the checks of the task; a constraint is a "do not touch" rule.
async function poll() {
  let next = { state: 'offline', detail: '' };
  try {
    // With a timeout: a request that hangs would otherwise freeze the badge on its last state.
    const res = await fetch('/api/env/status', { cache: 'no-store', signal: AbortSignal.timeout(10000) });
    // The session ended (expired, or signed out in another tab): back to sign in.
    if (res.status === 401) return location.reload();
    if (res.ok) next = await res.json();
  } catch { /* stays offline */ }
  applyStatus(next);
  if (!isLive()) showStatus(next);
  setTimeout(poll, 2500);
}

// The state of the environment, from a poll or from the live stream, whichever is first.
function applyStatus(next) {
  if (next.state === 'ready' && state !== 'ready') reconnectTerminals();
  state = next.state;
  jobId = next.job?.id ?? null;
  // An exam's tasks share one terminal, available whenever its cluster is.
  if (state === 'ready' && !examJob && currentQuestion()?.category.sim) unlockTerminals();
  const badge = $('env-status');
  badge.className = `status ${state}`;
  badge.textContent = state === 'starting' && next.detail ? next.detail : labels[state] ?? state;
  updateButtons();
  prepareIfWanted();
}

// settled runs for every answer, even if the page has moved on to another question meanwhile: it is for
// what the answer means for the page, whereas render is for what to show about it.
async function action(url, pending, render, settled) {
  const startedIn = visit;
  busy = true;
  updateButtons();
  showResult('pending', pending);
  try {
    const res = await fetch(url, { method: 'POST' });
    const body = await res.json();
    settled?.(body, res.status);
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
    // A scenario holds the cluster only from "Next"; an exam, which has no intro, from the start.
    hold(Boolean(q) && q.type !== 'quiz' && q.category.sim);
    if (q) setInScenario(q.type !== 'quiz' && !q.category.sim);
    if (!sameExam) scenarioReady = false;
    visit++;
    wantsPrepare = false;
    $('result').hidden = true;
    if (!sameExam) examJob = null;
    updateButtons();
  });
  onScenarioStart((q) => {
    // An exam prepares all of its questions itself, once the candidate starts it.
    hold(true);
    if (q.category.sim) return;
    scenarioReady = false;
    lockTerminals();
    updateButtons();
    wantsPrepare = true;
    showResult('pending', 'Waiting for the environment...');
    prepareIfWanted();
  });
  $('check').onclick = () => {
    const { id } = currentQuestion();
    action(`/api/check/${id}`, 'Checking your answer...', (r) => {
      if (r.passed) {
        markSolved(id, { minutes: Math.max(1, Math.round((Date.now() - readyAt) / 60000)),
          score: `${r.checks?.length ?? 0} / ${r.checks?.length ?? 0} checks passed` });
        emit('solved', id);
      } else if (Array.isArray(r.checks) && !r.error) {
        recordFailure(id, scoreOf(r.checks));
      }
      showResult(r.passed ? 'ok' : 'bad', r.passed ? 'Correct!' : 'Not correct yet', r.checks, r.error,
        r.passed ? null : scoreOf(r.checks));
      if (r.passed) {
        $('result').append(solvedActions());
        $('result').scrollTop = $('result').scrollHeight;
      }
    });
  };
  $('reset-cluster').onclick = () => {
    if (!confirm('Delete the lab cluster and create a fresh one? Everything you did in it will be lost.')) return;
    action('/api/env/reset', 'Resetting the cluster...',
      (r) => {
        if (!r.ok) return showResult('bad', 'Reset failed', [], r.output);
        const q = currentQuestion();
        if (q && !q.category.sim) return queuePrepare();
        showResult('pending', 'The cluster is being recreated. This takes a minute or two.');
      },
      // Only an accepted reset: a refused one (busy) leaves the page and the cluster as they were.
      (r) => afterReset(r, () => {
        forgetPrepared();
        emit('reset');
        scenarioReady = false;
        if (currentQuestion()) lockTerminals();
      }));
  };
  let copied;
  $('env-details-copy').onclick = async (e) => {
    const button = e.currentTarget;
    try {
      await copyText(shownLogText());
      button.textContent = 'Copied';
    } catch {
      button.textContent = 'Could not copy';
    }
    clearTimeout(copied);
    copied = setTimeout(() => { button.textContent = 'Copy logs'; }, 1500);
  };
  // A hidden list has no height, so it can only be scrolled to its newest step once it opens.
  $('env-details').addEventListener('toggle', (e) => {
    if (e.newState === 'open') $('env-details-log').scrollTop = $('env-details-log').scrollHeight;
  });
  openStream(applyStatus);
  poll();
}
