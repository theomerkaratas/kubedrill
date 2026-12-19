// The Review view: what you got wrong or only partly right, to try again.
//
// This file is the selection and nothing else, so it can be tested without a page. Where the attempts
// come from is `attempts()` in sessions.js, the one function to replace when they are kept on the
// server. An attempt is { id, at, passed, ok?, total? }: `at` is when it happened (ms, 0 if unknown),
// `ok` / `total` the requirements met, when the check reports them.

export const MAX_SESSION = 20;
export const DEFAULT_SESSION = 5;

// null for a pass, otherwise how it failed: nothing right, or some of it.
export function kindOf(attempt) {
  if (attempt.passed) return null;
  return attempt.ok > 0 && attempt.total > attempt.ok ? 'partial' : 'failed';
}

// The questions to review, newest first: the latest attempt of each question, if it did not pass and
// the question has not been solved since (`solved`, a Set of ids).
export function select(attempts, solved = new Set()) {
  const latest = new Map();
  for (const a of attempts) {
    const seen = latest.get(a.id);
    if (!seen || (a.at ?? 0) >= (seen.at ?? 0)) latest.set(a.id, a);
  }
  return [...latest.values()]
    .filter((a) => !solved.has(a.id) && kindOf(a))
    .map((a) => ({ id: a.id, kind: kindOf(a), at: a.at ?? 0, ok: a.ok, total: a.total }))
    .sort((a, b) => b.at - a.at || (a.id < b.id ? -1 : 1));
}

// A session count from what was typed: a whole number from 1 to MAX_SESSION.
export function clampCount(value, fallback = DEFAULT_SESSION) {
  const n = Math.floor(Number(value));
  if (!Number.isFinite(n)) return fallback;
  return Math.min(MAX_SESSION, Math.max(1, n));
}

// The first n entries, which are the newest.
export const pick = (entries, n) => entries.slice(0, clampCount(n));

export function ago(at, now = Date.now()) {
  if (!at) return '';
  const minutes = Math.floor((now - at) / 60000);
  if (minutes < 1) return 'just now';
  if (minutes < 60) return `${minutes} min ago`;
  const hours = Math.floor(minutes / 60);
  if (hours < 24) return `${hours} h ago`;
  const days = Math.floor(hours / 24);
  return days === 1 ? 'yesterday' : `${days} days ago`;
}
