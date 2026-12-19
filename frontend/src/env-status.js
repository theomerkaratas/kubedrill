import { describeStatus } from './prep.js';

const $ = (id) => document.getElementById(id);

// The backend pushes every step as it happens, also while the panel is closed, so the badge
// follows at once. Polling stays as a fallback if the stream isn't available.
let stream = null;
let live = false;
export const isLive = () => live;
let shownStatus = null;
let shownAt = 0;
let ticker = null;

export function showStatus(status) {
  shownStatus = status;
  shownAt = Date.now();
  renderDetails(status);
}

export function openStream(onStatus) {
  closeStream();
  stream = new EventSource('/api/env/events');
  stream.onmessage = (e) => {
    live = true;
    const status = JSON.parse(e.data);
    showStatus(status);
    onStatus(status);
  };
  stream.onerror = () => { live = false; }; // EventSource reconnects by itself
  // "Running for" counts up between events too.
  ticker = setInterval(() => {
    if (!live || !shownStatus) return;
    renderDetails({ ...shownStatus, elapsed: shownStatus.elapsed + Math.floor((Date.now() - shownAt) / 1000) });
  }, 1000);
}

export function closeStream() {
  stream?.close();
  stream = null;
  live = false;
  clearInterval(ticker);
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
export const shownLogText = () => logText;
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
