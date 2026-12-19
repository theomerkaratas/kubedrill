import { noteSolved, resetSessions } from './sessions.js';
import { markSolved as storeSolved, saveAttempt, solvedSet } from './progress.js';

// What is solved, the results, the sessions and the quiz answers are kept per account on the server
// (progress.js). The keys below are for what belongs to this browser and its lab cluster only.
let solvedKey = 'solved';
// The account's own prefix, for what other modules keep in localStorage under it.
export const accountKey = () => solvedKey;
export function setUser(user) {
  solvedKey = `solved:${user.id}`;
  resetSessions();
}
export const userKey = (name) => `${solvedKey}:${name}`;

function preparedSet() {
  try { return new Set(JSON.parse(localStorage.getItem(`${solvedKey}:prepared`)) ?? []); } catch { return new Set(); }
}
export const wasPrepared = (id) => preparedSet().has(id);
export function markPrepared(id) {
  try { localStorage.setItem(`${solvedKey}:prepared`, JSON.stringify([...preparedSet().add(id)])); } catch {}
}
export function forgetPrepared() {
  try {
    localStorage.removeItem(`${solvedKey}:prepared`);
    // A new cluster also ends every exam attempt that was running in the old one.
    for (const key of Object.keys(localStorage)) {
      if (key.startsWith(`${solvedKey}:exam:`)) localStorage.removeItem(key);
    }
  } catch {}
}
export function forgetPreparedOf(items) {
  const left = preparedSet();
  for (const q of items) left.delete(q.id);
  try { localStorage.setItem(`${solvedKey}:prepared`, JSON.stringify([...left])); } catch {}
}

// An exam that is running, paused or not scored yet lives in the cluster.
export function examNeedsCluster() {
  try {
    return Object.keys(localStorage).some((key) => {
      if (!key.startsWith(`${solvedKey}:exam:`)) return false;
      const s = JSON.parse(localStorage.getItem(key));
      return s && (s.status !== 'ended' || !s.results);
    });
  } catch { return true; }
}
export function forgetPreparedMarks() {
  try { localStorage.removeItem(`${solvedKey}:prepared`); } catch {}
}

// Questions of an exam simulator marked to come back to.
export function flagged() {
  try { return new Set(JSON.parse(localStorage.getItem(`${solvedKey}:flags`)) ?? []); } catch { return new Set(); }
}
export function toggleFlag(id) {
  const flags = flagged();
  if (!flags.delete(id)) flags.add(id);
  try { localStorage.setItem(`${solvedKey}:flags`, JSON.stringify([...flags])); } catch {}
}

export const solved = solvedSet;

// result: { minutes, score } of this completion, shown when a finished row is clicked.
export function markSolved(id, result) {
  storeSolved(id, result);
  noteSolved(id);
}

// A check of a hands-on question that ran and did not pass, for the Review view. `score` is
// { ok, total } (requirements met), or null when the check does not count them.
export function recordFailure(id, score) {
  saveAttempt(id, { at: Date.now(), ok: score?.ok ?? 0, total: score?.total ?? 0 });
}
