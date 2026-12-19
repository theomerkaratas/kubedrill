import { examNeedsCluster, forgetPreparedMarks } from './store.js';

// While a scenario or an exam is open, this tab holds a lease on the cluster. Without
// any lease the backend stops the cluster; an expired lease covers a closed tab.
const LEASE_RENEW = 20000;
const lease = Array.from(crypto.getRandomValues(new Uint8Array(12)), (b) => b.toString(16).padStart(2, '0')).join('');
let holding = false;
// The open page is a scenario (not an exam): leaving it deletes its environment.
let inScenario = false;
export const setInScenario = (value) => { inScenario = value; };

// now: the user navigated away, as opposed to a page that closes and may just be reloading.
function releaseUrl(now = false) {
  if (!inScenario || examNeedsCluster()) return `/api/env/release/${lease}`;
  forgetPreparedMarks();
  return `/api/env/release/${lease}?discard=1${now ? '&now=1' : ''}`;
}

function renew() {
  if (holding) fetch(`/api/env/lease/${lease}`, { method: 'POST' }).catch(() => {});
}

export function hold(wanted) {
  if (wanted === holding) return;
  holding = wanted;
  if (wanted) return renew();
  fetch(releaseUrl(true), { method: 'POST', keepalive: true }).catch(() => {});
}

export function initLease() {
  setInterval(renew, LEASE_RENEW);
  document.addEventListener('visibilitychange', () => { if (!document.hidden) renew(); });
  addEventListener('online', renew);
  addEventListener('pageshow', renew);
  // Best effort only: if this never arrives, the lease expires on the server.
  addEventListener('pagehide', () => {
    if (holding) navigator.sendBeacon(releaseUrl());
  });
}
