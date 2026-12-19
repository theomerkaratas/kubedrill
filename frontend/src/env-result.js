const $ = (id) => document.getElementById(id);

// The score and the result box under a check, a setup or a reset.
export function scoreOf(checks = []) {
  const needs = checks.filter((c) => c.kind !== 'constraint');
  if (!needs.length) return null;
  return { ok: needs.filter((c) => c.ok).length, total: needs.length,
    broken: checks.filter((c) => c.kind === 'constraint' && !c.ok).length };
}

export function showResult(kind, title, lines = [], output = '', score = null) {
  const box = $('result');
  box.hidden = false;
  box.className = `result ${kind}`;
  const heading = document.createElement('strong');
  heading.textContent = title;
  const list = document.createElement('ul');
  list.append(...lines.map((c) => {
    const li = document.createElement('li');
    li.className = c.ok ? 'ok' : c.kind === 'constraint' ? 'bad rule' : 'bad';
    li.textContent = `${c.ok ? '✓' : '✗'} ${c.kind === 'constraint' && !c.ok ? 'Rule broken: ' : ''}${c.message}`;
    if (c.why && !c.ok) {
      const why = document.createElement('span');
      why.className = 'why';
      why.textContent = c.why;
      li.append(why);
    }
    return li;
  }));
  box.replaceChildren(heading);
  if (score) {
    const line = document.createElement('p');
    line.className = 'score';
    line.textContent = `${score.ok} of ${score.total} requirements done (${Math.round((100 * score.ok) / score.total)}%)${score.broken ? ` · ${score.broken} rule${score.broken === 1 ? '' : 's'} broken` : ''}`;
    const bar = document.createElement('div');
    bar.className = 'score-bar';
    const fill = document.createElement('i');
    fill.style.width = `${(100 * score.ok) / score.total}%`;
    bar.append(fill);
    box.append(line, bar);
  }
  box.append(list);
  if (output) {
    const pre = document.createElement('pre');
    pre.textContent = output;
    box.append(pre);
  }
}
