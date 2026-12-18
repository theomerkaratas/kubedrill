// "Clusters" in the top bar: the Kubernetes clusters running on this machine, with a way
// to stop the ones that are only eating CPU. The button is always there. The list is loaded
// when it is opened, and says so while it does.
const $ = (id) => document.getElementById(id);
const stopping = new Set();
let timer = null;
let request = 0;

function el(tag, className, text) {
  const node = document.createElement(tag);
  if (className) node.className = className;
  if (text != null) node.textContent = text;
  return node;
}

const memory = (bytes) => (bytes >= 1024 ** 3 ? `${(bytes / 1024 ** 3).toFixed(1)} GB` : `${Math.round(bytes / 1024 ** 2)} MB`);

function note(text) {
  $('clusters-note').textContent = text;
}

function render(clusters) {
  $('clusters-list').replaceChildren(...clusters.map((c) => {
    const item = el('li');
    const text = el('span', 'clusters-text');
    text.append(el('span', 'clusters-name', c.name),
      el('span', 'clusters-meta', `${c.type} · ${c.cpu.toFixed(1)} CPU · ${memory(c.memory)}`));
    item.append(text);
    if (c.current) {
      item.append(el('span', 'clusters-current', 'This app'));
    } else {
      const button = el('button', '', stopping.has(c.id) ? 'Stopping...' : 'Stop');
      button.type = 'button';
      button.disabled = stopping.has(c.id);
      button.onclick = () => stop(c, clusters);
      item.append(button);
    }
    return item;
  }));
}

async function refresh() {
  const mine = ++request;
  clearTimeout(timer);
  try {
    const res = await fetch('/api/clusters', { cache: 'no-store' });
    const body = await res.json();
    if (mine !== request) return;
    if (!res.ok) throw new Error(body.error);
    render(body.clusters);
    $('clusters-empty').hidden = body.clusters.length > 0;
  } catch (err) {
    if (mine !== request) return;
    note(`Could not load the clusters: ${err.message}`);
  }
  $('clusters-loading').hidden = true;
  if ($('clusters').matches(':popover-open')) timer = setTimeout(refresh, 5000);
}

async function stop(cluster, clusters) {
  if (!confirm(`Stop "${cluster.name}"?\n\nNothing is deleted, but whatever is running in it stops until you start it again.`)) return;
  stopping.add(cluster.id);
  note('');
  render(clusters);
  try {
    const res = await fetch('/api/clusters/stop', {
      method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ id: cluster.id }),
    });
    if (!res.ok) throw new Error((await res.json()).error);
  } catch (err) {
    note(`Could not stop ${cluster.name}: ${err.message}`);
  }
  stopping.delete(cluster.id);
  refresh();
}

export function initClusters() {
  $('clusters').addEventListener('toggle', (e) => {
    clearTimeout(timer);
    if (e.newState !== 'open') return;
    // The button is always there. The list is fetched when it is opened, so say so while it loads.
    note('');
    $('clusters-list').replaceChildren();
    $('clusters-empty').hidden = true;
    $('clusters-loading').hidden = false;
    refresh();
  });
}
