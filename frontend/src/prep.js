// What the status badge's popover says. It is built only from the backend's answer to
// /api/env/status: the open page says nothing about what the environment is doing.
const phases = {
  starting: 'Starting the cluster',
  ready: 'Nothing is being prepared',
  preparing: 'Preparing',
  warming: 'Getting your next environment ready',
  stopping: 'Stopping the cluster',
  stopped: 'The cluster is stopped',
  error: 'The environment has a problem',
  offline: 'No answer from the environment',
};

export function duration(seconds) {
  const s = Math.max(0, Math.floor(seconds));
  return s < 60 ? `${s}s` : `${Math.floor(s / 60)}m ${s % 60}s`;
}

export function describeStatus(status) {
  const state = status?.state ?? 'offline';
  const job = state === 'preparing' ? status.job : null;
  const rows = [];
  let title = phases[state] ?? state;
  let note = '';
  if (job?.exam) {
    title = 'Preparing an exam task';
    rows.push(['Exam', job.exam.name], ['Question', `${job.exam.number} of ${job.exam.total}`], ['Task', job.title]);
  } else if (job?.title) {
    title = 'Preparing a scenario';
    rows.push(['Track', job.track], ['Category', job.category], ['Scenario', job.title]);
  } else if (state === 'preparing') {
    note = job?.id ? `Running the setup of ${job.id}. No further details are available.` : 'Details of this work are not available.';
  } else if (status?.detail) {
    note = status.detail;
  }
  if (['preparing', 'starting', 'warming', 'stopping'].includes(state) && Number.isFinite(status?.elapsed)) {
    rows.push(['Running for', duration(status.elapsed)]);
  }
  if (status?.nodes === 1) rows.push(['Nodes', 'One (single-node lab, LAB_NODES=1). Scenarios which need the worker are marked.']);
  else if (status?.nodes === 2) rows.push(['Nodes', 'Two: a control plane and a worker']);
  return { title, rows: rows.filter(([, value]) => value), note };
}
