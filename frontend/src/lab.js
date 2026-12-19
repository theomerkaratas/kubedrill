// What the lab is made of, as the backend reports it in /api/env/status: 2 nodes (a control plane and a
// worker), or 1 with LAB_NODES=1. Scenarios marked "needs": ["worker"] in index.json can't run on one.
let nodes = 2;

export const labNodes = () => nodes;

// Returns true if the number changed.
export function setLabNodes(n) {
  const next = n === 1 ? 1 : 2;
  const changed = next !== nodes;
  nodes = next;
  return changed;
}

export const needsFullLab = (q) => nodes === 1 && Boolean(q?.needs?.includes('worker'));
