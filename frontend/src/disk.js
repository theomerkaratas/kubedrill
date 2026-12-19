// What the lab keeps on disk (its nested Docker: the node image, the cluster, layers of earlier
// scenarios), and a button to remove what nothing uses. It sits in the Sessions popover.

export const CONFIRM = 'Remove the unused images and stopped containers from the lab?\n\n'
  + 'The running cluster and its node image stay, so your next scenario starts as usual. '
  + 'An image that a later scenario needs is downloaded again the first time it is used.';

const size = (bytes) => (bytes >= 1e9 ? `${(bytes / 1e9).toFixed(1)} GB` : `${Math.round(bytes / 1e6)} MB`);

// The line under "Disk": what the lab uses, and whether there is anything to clean.
export function describeDisk(d) {
  if (!d || !Number.isFinite(d.total)) return { text: 'Disk: not available', canClean: false };
  const n = (d.unusedImages ?? 0) + (d.stoppedContainers ?? 0);
  return { text: `Disk: ${size(d.total)}${n ? ` · ${n} unused to remove` : ' · nothing to clean up'}`, canClean: n > 0 };
}

export function describeCleanup(status, body) {
  if (status === 409) return 'The lab is busy: a setup, an exam or a check is in progress. Try again when it is done.';
  if (status !== 200 || !body?.ok) return `Cleanup failed${body?.output ? `: ${body.output}` : ''}`;
  const freed = body.freed > 0 ? `freed ${size(body.freed)}` : 'nothing to free';
  return `Done: removed ${body.removedImages} images and ${body.removedContainers} containers, ${freed}`;
}

export async function readDisk(fetchFn = fetch) {
  try {
    const res = await fetchFn('/api/env/disk', { cache: 'no-store' });
    return res.ok ? await res.json() : null;
  } catch { return null; }
}

// Asks first. Resolves to the sentence to show, or null if the person said no.
export async function cleanUp({ fetchFn = fetch, confirmFn = (text) => confirm(text) } = {}) {
  if (!confirmFn(CONFIRM)) return null;
  try {
    const res = await fetchFn('/api/env/cleanup', { method: 'POST' });
    return describeCleanup(res.status, await res.json().catch(() => null));
  } catch { return 'Cleanup failed: no answer from the lab'; }
}

export function initDisk() {
  const popover = document.getElementById('history');
  const line = document.getElementById('disk-line');
  const button = document.getElementById('disk-clean');
  const note = document.getElementById('disk-note');
  const refresh = async () => {
    const { text, canClean } = describeDisk(await readDisk());
    line.textContent = text;
    button.disabled = !canClean;
  };
  popover.addEventListener('toggle', (e) => {
    if (e.newState !== 'open') return;
    note.textContent = '';
    line.textContent = 'Disk: loading...';
    button.disabled = true;
    refresh();
  });
  button.addEventListener('click', async () => {
    button.disabled = true;
    note.textContent = '';
    const message = await cleanUp();
    if (message) note.textContent = message;
    await refresh();
  });
}
