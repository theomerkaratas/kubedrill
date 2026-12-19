// Everything a signed-in user has achieved, kept on the server and mirrored in this browser:
//   solved      question id -> { minutes?, score? }   the scenarios and questions that were passed
//   sessions    study sessions and scored exam attempts, oldest first (the newest KEEP are kept)
//   answers     question id -> { text, correct }      the chosen options of the multiple-choice quizzes
//   attempts    question id -> { at, ok, total }      the latest check of a hands-on question that did not pass
//
// Reads are synchronous and come from memory. Memory is a cache that is also saved in localStorage, so
// the page works when the API cannot be reached. Writes change memory and the cache at once and are
// queued in an outbox that is saved too; the outbox is sent in order, again later when that fails, and
// when the browser comes back online or the tab is hidden. At sign-in the server's copy replaces the
// cache, with whatever is still waiting in the outbox applied on top of it.
//
// Renamed questions (aliases, see aliases.js): what was saved under an old id is read as the current
// id's, and the current id's own entry wins where both exist. Writes always use the current id.
//
// What describes the local lab cluster (prepared marks, an exam attempt that is running, the running
// mock exam) is not progress and stays in localStorage, in questions.js, exam.js and mock.js.
import { cleanAliases, oldIdsOf, resolveId } from './aliases.js';

export const KEEP = 500;
const LOAD_WAIT = 3000; // how long sign-in waits for the server before it starts from the cache
const REQUEST_TIMEOUT = 8000;
const RETRY_FROM = 2000;
const RETRY_MAX = 5 * 60 * 1000;

export const emptyState = () => ({ solved: {}, sessions: [], answers: {}, attempts: {} });
const clone = (v) => JSON.parse(JSON.stringify(v));
const isObject = (v) => v !== null && typeof v === 'object' && !Array.isArray(v);

// A result is only ever { minutes, score }, and only what is set.
function cleanResult(r) {
  const out = {};
  if (r && Number.isFinite(r.minutes)) out.minutes = r.minutes;
  if (r && typeof r.score === 'string') out.score = r.score;
  return out;
}

// { at, ok, total } with whole numbers, ok no more than total; or null.
function cleanAttempt(a) {
  if (!isObject(a) || !Number.isFinite(a.at) || a.at < 0) return null;
  const total = Number.isInteger(a.total) && a.total >= 0 ? a.total : 0;
  const ok = Number.isInteger(a.ok) && a.ok >= 0 ? Math.min(a.ok, total) : 0;
  return { at: a.at, ok, total };
}

function upsertSession(sessions, session) {
  const i = sessions.findIndex((s) => s.id === session.id);
  if (i >= 0) sessions[i] = session;
  else sessions.push(session);
  sessions.sort((a, b) => a.ended - b.ended || (a.id < b.id ? -1 : 1));
  if (sessions.length > KEEP) sessions.splice(0, sessions.length - KEEP);
}

// One change, applied to a state. The same function makes the change locally and replays the outbox
// over a fresh copy from the server, so the two cannot disagree.
export function apply(state, op) {
  switch (op.t) {
    case 'solved':
      state.solved[op.id] = { ...state.solved[op.id], ...cleanResult(op.result) };
      break;
    case 'session':
      upsertSession(state.sessions, clone(op.session));
      break;
    case 'answer':
      state.answers[op.id] = { text: op.answer.text, correct: Boolean(op.answer.correct) };
      break;
    case 'attempt': {
      const a = cleanAttempt(op.attempt);
      if (a && !(state.attempts[op.id]?.at > a.at)) state.attempts[op.id] = a;
      break;
    }
    case 'clear':
      for (const id of op.ids) delete state.answers[id];
      break;
  }
  return state;
}

// What the server (or an old copy of the cache) sent, with anything unexpected dropped.
export function normalize(raw) {
  const state = emptyState();
  if (!isObject(raw)) return state;
  if (isObject(raw.solved)) {
    for (const [id, r] of Object.entries(raw.solved)) state.solved[id] = cleanResult(r);
  }
  if (Array.isArray(raw.sessions)) {
    for (const s of raw.sessions) {
      if (isObject(s) && typeof s.id === 'string' && Number.isFinite(s.ended)) upsertSession(state.sessions, clone(s));
    }
  }
  if (isObject(raw.answers)) {
    for (const [id, a] of Object.entries(raw.answers)) {
      if (isObject(a) && typeof a.text === 'string') state.answers[id] = { text: a.text, correct: Boolean(a.correct) };
    }
  }
  if (isObject(raw.attempts)) {
    for (const [id, a] of Object.entries(raw.attempts)) {
      const clean = cleanAttempt(a);
      if (clean) state.attempts[id] = clean;
    }
  }
  return state;
}

const isEmpty = (s) => !Object.keys(s.solved).length && !s.sessions.length && !Object.keys(s.answers).length;

// What older versions kept in localStorage for this user, as a state.
export function readLegacy(storage, uid) {
  const read = (key) => {
    try { return JSON.parse(storage.getItem(key)); } catch { return null; }
  };
  const base = `solved:${uid}`;
  const state = emptyState();
  const ids = read(base);
  if (Array.isArray(ids)) for (const id of ids) if (typeof id === 'string') state.solved[id] = {};
  const results = read(`${base}:sessions:results`);
  if (isObject(results)) {
    for (const [id, r] of Object.entries(results)) if (id in state.solved) state.solved[id] = cleanResult(r);
  }
  const sessions = normalize({ sessions: read(`${base}:sessions`) }).sessions;
  state.sessions = sessions;
  const prefix = `${base}:quiz:`;
  for (let i = 0; i < storage.length; i++) {
    const key = storage.key(i);
    if (!key?.startsWith(prefix)) continue;
    Object.assign(state.answers, normalize({ answers: read(key) }).answers);
  }
  return state;
}

function removeLegacy(storage, uid) {
  const base = `solved:${uid}`;
  const keys = [base, `${base}:sessions`, `${base}:sessions:results`];
  for (let i = 0; i < storage.length; i++) {
    const key = storage.key(i);
    if (key?.startsWith(`${base}:quiz:`)) keys.push(key);
  }
  for (const key of keys) storage.removeItem(key);
}

// Folds `extra` into `state` without overwriting anything `state` has.
function fillFrom(state, extra) {
  for (const [id, r] of Object.entries(extra.solved)) state.solved[id] = { ...r, ...state.solved[id] };
  for (const s of extra.sessions) if (!state.sessions.some((x) => x.id === s.id)) upsertSession(state.sessions, s);
  for (const [id, a] of Object.entries(extra.answers)) if (!(id in state.answers)) state.answers[id] = a;
}

const PATH = '/api/progress';

// The request that carries an operation to the server.
function requestOf(op) {
  switch (op.t) {
    case 'solved': return ['PUT', `${PATH}/solved/${encodeURIComponent(op.id)}`, cleanResult(op.result)];
    case 'session': return ['PUT', `${PATH}/sessions/${encodeURIComponent(op.session.id)}`, op.session];
    case 'answer': return ['PUT', `${PATH}/answers/${encodeURIComponent(op.id)}`, op.answer];
    case 'attempt': return ['PUT', `${PATH}/attempts/${encodeURIComponent(op.id)}`, cleanAttempt(op.attempt)];
    case 'clear': return ['POST', `${PATH}/answers/clear`, { ids: op.ids }];
    default: return null;
  }
}

// Wrappers: setTimeout must not be called with the timers object as its `this` (browsers refuse).
const realTimers = { set: (fn, ms) => setTimeout(fn, ms), clear: (id) => clearTimeout(id) };

export function createProgress({ storage, fetch: doFetch, timers = realTimers }) {
  let uid = null;
  let state = emptyState();
  let outbox = [];
  let tail = Promise.resolve(); // network work runs one piece at a time
  let retryTimer = null;
  let failures = 0;
  let flushTimer = null;
  let legacy = null; // an older version's data that the server has not confirmed yet
  let aliases = {};
  let olds = new Map();
  const current = (id) => resolveId(aliases, id);
  const unique = (ids) => [...new Set(ids.map(current))];
  // What is saved for a current id: under its old ids, then under itself.
  const merged = (id) => Object.assign({}, ...[...(olds.get(id) ?? []), id].map((x) => state.solved[x]));
  const answersNow = () => {
    const out = {};
    for (const [id, a] of Object.entries(state.answers)) if (current(id) !== id) out[current(id)] = a;
    for (const [id, a] of Object.entries(state.answers)) if (current(id) === id) out[id] = a;
    return out;
  };

  const key = (name) => `progress:${uid}:${name}`;
  const put = (name, value) => { try { storage.setItem(key(name), JSON.stringify(value)); } catch {} };
  const get = (name) => { try { return JSON.parse(storage.getItem(key(name))); } catch { return null; } };
  const saveCache = () => put('cache', state);
  const saveOutbox = () => put('outbox', outbox);
  const serial = (fn) => {
    const run = tail.then(fn, fn);
    tail = run.catch(() => {});
    return run;
  };

  // 'ok', 'drop' (the server refused this one for good) or 'retry' (try again later).
  async function request(method, url, body, extra = {}) {
    let res;
    try {
      res = await doFetch(url, {
        method,
        headers: body === undefined ? {} : { 'Content-Type': 'application/json' },
        body: body === undefined ? undefined : JSON.stringify(body),
        cache: 'no-store',
        signal: typeof AbortSignal?.timeout === 'function' ? AbortSignal.timeout(REQUEST_TIMEOUT) : undefined,
        ...extra,
      });
    } catch { return { result: 'retry' }; }
    if (res.ok) return { result: 'ok', res };
    // Not signed in (the session ended) and too many requests are worth another try; any other 4xx
    // means this request will never be accepted, so it must not block the ones behind it.
    if (res.status === 401 || res.status === 408 || res.status === 429 || res.status >= 500) return { result: 'retry' };
    return { result: 'drop', status: res.status };
  }

  function scheduleRetry() {
    if (retryTimer || uid == null) return;
    const wait = Math.min(RETRY_MAX, RETRY_FROM * 2 ** Math.min(failures, 10));
    failures++;
    retryTimer = timers.set(() => { retryTimer = null; sync(); }, wait);
  }

  function flush() {
    return serial(async () => {
      timers.clear(flushTimer);
      flushTimer = null;
      while (outbox.length) {
        const req = requestOf(outbox[0]);
        const out = req ? await request(req[0], req[1], req[2], { keepalive: true }) : { result: 'drop' };
        if (out.result === 'retry') {
          scheduleRetry();
          return false;
        }
        outbox.shift();
        saveOutbox();
      }
      failures = 0;
      return true;
    });
  }

  function enqueue(op) {
    if (uid == null) return;
    apply(state, op);
    saveCache();
    if (op.t === 'session') outbox = outbox.filter((o) => !(o.t === 'session' && o.session.id === op.session.id));
    outbox.push(op);
    saveOutbox();
    if (!flushTimer) flushTimer = timers.set(() => { flushTimer = null; flush(); }, 300);
  }

  // Sends what an older version kept in localStorage. Those keys stay as they are, a complete backup,
  // until the server has answered; after that they are removed.
  async function importLegacy() {
    const out = await request('POST', `${PATH}/import`, legacy);
    if (out.result === 'ok') {
      put('imported', 'done');
      removeLegacy(storage, uid);
      legacy = null;
      return true;
    }
    if (out.result === 'drop') {
      put('imported', 'rejected'); // keep the old keys; do not ask again
      legacy = null;
      return true;
    }
    scheduleRetry();
    return false;
  }

  // Import (once), send the outbox, then replace the cache with the server's copy.
  function sync() {
    return serial(async () => {
      if (legacy && !(await importLegacy())) return false;
      return true;
    }).then(async (ok) => {
      if (!ok || !(await flush())) return false;
      return serial(async () => {
        const out = await request('GET', `${PATH}/all`);
        if (out.result !== 'ok') {
          if (out.result === 'retry') scheduleRetry();
          return false;
        }
        let fresh;
        try { fresh = normalize(await out.res.json()); } catch { return false; }
        for (const op of outbox) apply(fresh, op); // changes made while this was running, or still waiting
        state = fresh;
        saveCache();
        failures = 0;
        return true;
      });
    });
  }

  return {
    // Starts for a user: the cache (and anything an older version stored) is usable at once; the server
    // is asked, and waited for up to LOAD_WAIT. Resolves to whether the server's copy was loaded.
    async load(user, { wait = LOAD_WAIT } = {}) {
      uid = user.id;
      state = normalize(get('cache'));
      outbox = (get('outbox') ?? []).filter((op) => isObject(op) && requestOf(op));
      failures = 0;
      timers.clear(retryTimer);
      retryTimer = null;
      legacy = null;
      const imported = get('imported');
      if (imported !== 'done' && imported !== 'rejected') {
        const found = readLegacy(storage, uid);
        if (isEmpty(found)) put('imported', 'done');
        else {
          legacy = found;
          fillFrom(state, found); // shown right away, even when the server cannot be reached
          saveCache();
        }
      }
      let giveUp;
      const synced = sync().catch(() => false).finally(() => timers.clear(giveUp));
      return Promise.race([synced, new Promise((resolve) => { giveUp = timers.set(() => resolve(false), wait); })]);
    },
    flush,
    pending: () => outbox.length,
    setAliases(raw) {
      aliases = cleanAliases(raw);
      olds = oldIdsOf(aliases);
    },
    solvedSet: () => new Set(Object.keys(state.solved).map(current)),
    resultOf: (id) => {
      const r = merged(current(id));
      return r.minutes != null || r.score != null ? { ...r } : null;
    },
    markSolved: (id, result) => enqueue({ t: 'solved', id, result }),
    sessions: () => state.sessions.map((s) => {
      const out = clone(s);
      if (Array.isArray(out.solved)) out.solved = unique(out.solved);
      if (Array.isArray(out.answered)) out.answered = unique(out.answered);
      return out;
    }),
    saveSession: (session) => enqueue({ t: 'session', session }),
    answers: () => clone(answersNow()),
    // Failed checks, by current id; the newest one when a question was renamed.
    attempts: () => {
      const out = {};
      for (const [id, a] of Object.entries(state.attempts)) {
        const now = current(id);
        if (!(out[now]?.at > a.at)) out[now] = { ...a };
      }
      return out;
    },
    // A check that did not pass: ok of total requirements were met (0 of 0 when it does not say).
    saveAttempt: (id, attempt) => enqueue({ t: 'attempt', id, attempt }),
    // Makes the answers to `ids` what `wanted` says: set where it has one, removed where it has not.
    setAnswers(ids, wanted) {
      const clear = [];
      const saved = answersNow();
      for (const id of ids) {
        const have = saved[id];
        const want = wanted[id];
        if (!want) {
          // The old ids too, or the answer would come back through the alias.
          clear.push(...[id, ...(olds.get(id) ?? [])].filter((x) => x in state.answers));
        } else if (!have || have.text !== want.text || Boolean(have.correct) !== Boolean(want.correct)) {
          enqueue({ t: 'answer', id, answer: { text: want.text, correct: Boolean(want.correct) } });
        }
      }
      if (clear.length) enqueue({ t: 'clear', ids: clear });
    },
  };
}

// The instance the app uses, on the browser's own localStorage and fetch.
let shared = null;
function instance() {
  if (!shared) {
    shared = createProgress({ storage: localStorage, fetch: (...args) => fetch(...args) });
    shared.setAliases(known);
    const flush = () => shared.flush();
    if (typeof addEventListener === 'function') addEventListener('online', flush);
    if (typeof document !== 'undefined') {
      document.addEventListener('visibilitychange', () => { if (document.visibilityState === 'hidden') flush(); });
    }
  }
  return shared;
}

// For tests: use this instance instead of one on the browser's own storage.
export const useProgress = (p) => { shared = p; p.setAliases(known); };

// The aliases of the questions pack (manifest.json), for every read below.
let known = {};
export const setAliases = (raw) => {
  known = cleanAliases(raw);
  instance().setAliases(known);
};

export const initProgress = (user) => instance().load(user);
export const solvedSet = () => instance().solvedSet();
export const resultOf = (id) => instance().resultOf(id);
export const markSolved = (id, result) => instance().markSolved(id, result);
export const sessionList = () => instance().sessions();
export const saveSession = (session) => instance().saveSession(session);
export const savedAnswers = (ids) => {
  const all = instance().answers();
  return Object.fromEntries(ids.filter((id) => id in all).map((id) => [id, all[id]]));
};
export const savedAttempts = (ids) => {
  const all = instance().attempts();
  return Object.fromEntries(ids.filter((id) => id in all).map((id) => [id, all[id]]));
};
export const saveAttempt = (id, attempt) => instance().saveAttempt(id, attempt);
export const setAnswers = (ids, wanted) => instance().setAnswers(ids, wanted);
