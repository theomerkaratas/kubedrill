import { router } from './state.js';

// The page's own places, and the small pieces every list and message is built from.
export const content = document.getElementById('task-content');
export const menu = document.getElementById('menu');
const crumbs = document.getElementById('crumbs');

// A small window over the page: what a finished item took and scored.
function showResultDialog(title, lines, href) {
  const dialog = el('dialog', 'result-dialog');
  dialog.append(el('h2', '', title), ...lines.map((l) => el('p', '', l)));
  const actions = el('div', 'result-dialog-actions');
  const close = el('button', '', 'Close');
  close.type = 'button';
  close.onclick = () => dialog.close();
  const open = el('button', '', 'Open');
  open.type = 'button';
  open.onclick = () => { dialog.close(); history.pushState(null, '', href); router.route(); };
  actions.append(close, open);
  dialog.append(actions);
  dialog.addEventListener('close', () => dialog.remove());
  dialog.addEventListener('click', (e) => { if (e.target === dialog) dialog.close(); });
  document.body.append(dialog);
  dialog.showModal();
}

// A finished row opens its numbers first; the dialog has a button for the item itself.
export function withResult(node, title, lines) {
  node.addEventListener('click', (e) => {
    if (e.button !== 0 || e.metaKey || e.ctrlKey || e.shiftKey || e.altKey) return;
    e.preventDefault();
    showResultDialog(title, lines, node.getAttribute('href'));
  });
  return node;
}

export function el(tag, className, text) {
  const node = document.createElement(tag);
  if (className) node.className = className;
  if (text != null) node.textContent = text;
  return node;
}

// One icon for each kind of list, so that Scenarios, Questions, Exam and Quiz look the same on every page.
const ICONS = {
  scenarios: '<path d="M4 5h16v14H4z"/><path d="M7.5 10l3 2-3 2M12.5 15h4.5"/>',
  questions: '<circle cx="12" cy="12" r="9"/><path d="M9.2 9.3a2.9 2.9 0 1 1 4.3 2.5c-.9.5-1.5 1.1-1.5 2.2M12 17h.01"/>',
  exam: '<circle cx="12" cy="13.5" r="7.5"/><path d="M12 9.5v4l2.5 2M9.5 2.5h5"/>',
  quiz: '<path d="M13 2.5L4.5 13.5H11l-1 8 8.5-11H12z"/>',
};
function iconTile(kind) {
  const tile = el('span', 'row-tile icon');
  tile.innerHTML = `<svg viewBox="0 0 24 24" aria-hidden="true">${ICONS[kind]}</svg>`;
  return tile;
}

export function row({ href, tile, icon, title, description, meta, done, total, solvedMark, difficulty, needsFullLab }) {
  const node = el(href ? 'a' : 'div', href ? 'row' : 'row soon');
  if (href) node.href = href;
  if (solvedMark) node.classList.add('solved');
  const text = el('span', 'row-text');
  const heading = el('span', 'row-title', title);
  if (difficulty) {
    heading.append(el('span', `difficulty ${difficulty}`, difficulty));
    node.dataset.difficulty = difficulty;
  }
  if (needsFullLab) {
    heading.append(el('span', 'difficulty needs-full-lab', 'needs the full lab'));
    node.classList.add('needs-full-lab');
    node.title = 'This scenario needs the worker node. This lab runs one node (LAB_NODES=1).';
  }
  text.append(heading);
  if (description) text.append(el('span', 'row-desc', description));
  node.append(icon ? iconTile(icon) : el('span', 'row-tile', tile), text);
  if (meta) {
    const side = el('span', 'row-side');
    side.append(el('span', 'row-meta', meta));
    if (total) {
      const bar = el('span', 'row-bar');
      bar.append(el('i'));
      bar.firstChild.style.width = `${(100 * done) / total}%`;
      side.append(bar);
    }
    node.append(side);
  }
  return node;
}

export function renderMenu(title, subtitle, sections) {
  const page = el('div', 'menu-page');
  const head = el('div', 'menu-head');
  head.append(el('h1', '', title), el('p', '', subtitle));
  page.append(head);
  for (const section of sections.filter((s) => s.rows.length)) {
    const list = el('div', section.grid ? `rows grid${section.grid === 2 ? ' two' : ''}` : 'rows');
    list.append(...section.rows);
    if (section.title) page.append(el('h3', 'menu-section', section.title));
    page.append(list);
  }
  menu.replaceChildren(page);
  menu.scrollTop = 0;
}

export function setCrumbs(...parts) {
  crumbs.replaceChildren(...parts.map(([text, href]) => {
    const node = el(href ? 'a' : 'span', '', text);
    if (href) node.href = href;
    return node;
  }));
}

// A faint ship's wheel drawn in characters, shown behind empty states.
function wheelArt(size = 58) {
  const rows = [];
  for (let r = 0; r < size; r++) {
    let row = '';
    for (let c = 0; c < size / 0.6; c++) {
      const x = (c * 0.6 - size / 2) / (size / 2);
      const y = (r - size / 2) / (size / 2);
      const rho = Math.hypot(x, y);
      const step = (2 * Math.PI) / 7;
      const theta = Math.atan2(x, -y);
      const off = Math.abs(theta - Math.round(theta / step) * step) * rho;
      if ((rho > 0.55 && rho < 0.71) || (rho > 0.17 && rho < 0.29)) row += '0';
      else if (rho >= 0.29 && rho < 0.98 && off < 0.055) row += '~';
      else row += ' ';
    }
    rows.push(row);
  }
  return rows.join('\n');
}

export function showMessage(title, text) {
  content.innerHTML = `<div class="empty">
    <pre class="art" aria-hidden="true"></pre>
    <span class="icon">${document.querySelector('.logo').outerHTML}</span>
    <h2></h2><p></p>
  </div>`;
  content.querySelector('.art').textContent = wheelArt();
  content.querySelector('h2').textContent = title;
  content.querySelector('p').textContent = text;
}
