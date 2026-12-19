// A renamed question keeps its saved progress and its old URL: questions/manifest.json has
// "aliases": {"old-id": "new-id"}. Progress is saved under the id a question had when it was
// answered; the aliases are applied when it is read, so nothing on the server changes.
//
// The CI lint (backend/tools/lint_questions.py) refuses a bad map. This is the same rule, but
// forgiving: the browser drops what it cannot use, instead of failing.

// What the manifest says, as { old: new }: strings only, one hop. A key that is its own target, or
// whose target is itself renamed (a chain or a cycle), is dropped.
export function cleanAliases(raw) {
  const out = {};
  if (!raw || typeof raw !== 'object' || Array.isArray(raw)) return out;
  for (const [old, target] of Object.entries(raw)) {
    if (typeof target === 'string' && old !== target) out[old] = target;
  }
  // Judged on the whole map, not as keys are removed, so a cycle loses both ends.
  return Object.fromEntries(Object.entries(out).filter(([, target]) => !(target in out)));
}

export const resolveId = (aliases, id) => (Object.hasOwn(aliases, id) ? aliases[id] : id);

// current id -> the ids it used to have
export function oldIdsOf(aliases) {
  const out = new Map();
  for (const [old, target] of Object.entries(aliases)) out.set(target, [...(out.get(target) ?? []), old]);
  return out;
}

const idParts = (id) => id.match(/^(.+?)-(\d+)-/);

// Questions are opened at <topic path>/<number>, and the number is the one in the id. So the URL a
// renamed question used to have is the old id's number in the topic of the old id's name (the part
// before the number), as long as that topic still exists. Returns Map old path -> current path.
// `groups` are { key, quiz, path } and `byId` finds a question { type, path } by its current id.
export function renamedPaths(aliases, groups, byId) {
  const out = new Map();
  for (const [old, target] of Object.entries(aliases)) {
    const parts = idParts(old);
    const now = byId(target);
    if (!parts || !now) continue;
    for (const g of groups) {
      if (g.key === parts[1] && Boolean(g.quiz) === (now.type === 'quiz')) out.set(`${g.path}/${parseInt(parts[2], 10)}`, now.path);
    }
  }
  return out;
}
