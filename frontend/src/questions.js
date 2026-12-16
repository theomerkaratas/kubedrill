import { marked } from 'marked';
import DOMPurify from 'dompurify';

// Questions are loaded at runtime from /questions/index.json:
//   [{ "exam": "cka", "id": "helm-04-rollback", "title": "Helm: Roll back a broken release", "description": "..." }, ...]
// and the text of each one from /questions/<category>/<id>/question.md
//
// An id is "<category>-<number>-<slug>" and must be unique across all exams.
// Routes:  /menu               exams
//          /cka                categories of an exam
//          /cka/helm           scenario cards of a category
//          /cka/helm/4         one scenario
const content = document.getElementById('task-content');
const menu = document.getElementById('menu');
const crumbs = document.getElementById('crumbs');

const exams = [
  { key: 'cka', label: 'CKA', name: 'Certified Kubernetes Administrator' },
  { key: 'ckad', label: 'CKAD', name: 'Certified Kubernetes Application Developer' },
  { key: 'cks', label: 'CKS', name: 'Certified Kubernetes Security Specialist' },
].map((exam) => ({ ...exam, path: `/${exam.key}`, categories: [] }));

let questions = [];
let categories = [];
let current = null;
let request = 0;
const listeners = [];

export const currentQuestion = () => current;
export const onQuestionChange = (fn) => listeners.push(fn);

// Solved marks are kept per account.
let solvedKey = 'solved';
export function setUser(user) {
  solvedKey = `solved:${user.id}`;
}

function solved() {
  try { return new Set(JSON.parse(localStorage.getItem(solvedKey)) ?? []); } catch { return new Set(); }
}

export function markSolved(id) {
  try { localStorage.setItem(solvedKey, JSON.stringify([...solved().add(id)])); } catch {}
}

function groupByCategory(all) {
  const groups = new Map();
  for (const q of all) {
    const exam = exams.find((e) => e.key === q.exam);
    const [, key, number] = q.id.match(/^(.+?)-(\d+)-/);
    if (!groups.has(`${exam.key}/${key}`)) {
      const prefix = q.title.match(/^([^:]+): /);
      const label = prefix ? prefix[1] : key;
      const path = `${exam.path}/${label.toLowerCase().replace(/[^a-z0-9]+/g, '-')}`;
      const group = { label, path, exam, items: [] };
      groups.set(`${exam.key}/${key}`, group);
      exam.categories.push(group);
    }
    const group = groups.get(`${exam.key}/${key}`);
    q.category = group;
    q.file = `/questions/${key}/${q.id}/question.md`;
    q.path = `${group.path}/${parseInt(number, 10)}`;
    q.name = q.title.startsWith(`${group.label}: `) ? q.title.slice(group.label.length + 2) : q.title;
    group.items.push(q);
  }
  return [...groups.values()];
}

function el(tag, className, text) {
  const node = document.createElement(tag);
  if (className) node.className = className;
  if (text != null) node.textContent = text;
  return node;
}

function card(href, title, description) {
  const a = el('a', 'card');
  a.href = href;
  a.append(el('h2', '', title));
  if (description) a.append(el('p', '', description));
  return a;
}

function renderMenu(title, subtitle, cards) {
  const head = el('div', 'menu-head');
  head.append(el('h1', '', title), el('p', '', subtitle));
  const grid = el('div', 'cards');
  grid.append(...cards);
  menu.replaceChildren(head, grid);
  menu.scrollTop = 0;
}

function countCard(href, title, description, items) {
  const done = solved();
  const a = card(href, title, description);
  const n = items.filter((q) => done.has(q.id)).length;
  a.append(el('span', 'card-badge', `${items.length} Scenarios`));
  if (n) a.append(el('span', 'card-progress', `${n} / ${items.length} solved`));
  return a;
}

function renderHome() {
  renderMenu('kubedrill', 'Pick an exam', exams.map((exam) => {
    const items = exam.categories.flatMap((c) => c.items);
    if (items.length) return countCard(exam.path, exam.label, exam.name, items);
    const soon = el('div', 'card soon');
    soon.append(el('h2', '', exam.label), el('p', '', exam.name), el('span', 'card-badge', 'Coming soon'));
    return soon;
  }));
}

function renderExam(exam) {
  renderMenu(exam.label, 'Pick a category', exam.categories.map((c) => countCard(c.path, c.label, '', c.items)));
}

function renderCategory(c) {
  const done = solved();
  const n = c.items.filter((q) => done.has(q.id)).length;
  renderMenu(c.label, `${c.items.length} scenarios · ${n} solved`, c.items.map((q) => {
    const a = card(q.path, `${c.label}: ${q.name}`, q.description);
    if (done.has(q.id)) {
      const mark = el('span', 'card-check', '✓');
      mark.title = 'Solved';
      a.append(mark);
    }
    return a;
  }));
}

function setCrumbs(...parts) {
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

function showMessage(title, text) {
  content.innerHTML = `<div class="empty">
    <pre class="art" aria-hidden="true"></pre>
    <span class="icon">${document.querySelector('.logo').outerHTML}</span>
    <h2></h2><p></p>
  </div>`;
  content.querySelector('.art').textContent = wheelArt();
  content.querySelector('h2').textContent = title;
  content.querySelector('p').textContent = text;
}

async function loadText(q) {
  const mine = ++request;
  content.replaceChildren();
  try {
    const res = await fetch(q.file, { cache: 'no-store' });
    if (!res.ok) throw new Error(`HTTP ${res.status}`);
    const md = await res.text();
    if (mine !== request) return;
    content.innerHTML = DOMPurify.sanitize(marked.parse(md));
    content.scrollTop = 0;
  } catch (err) {
    if (mine === request) showMessage('Could not load this question', `${q.file}: ${err.message}`);
  }
}

// Every scenario opens on an intro of what it covers; "Next" reveals the task.
function setStage(stage) {
  document.body.dataset.stage = stage;
  document.getElementById('workspace').inert = stage === 'intro';
}

async function loadIntro(q) {
  const mine = request;
  const c = q.category;
  const body = document.getElementById('intro-body');
  body.replaceChildren();
  document.getElementById('intro-kicker').textContent = `${c.exam.label} · ${c.label} · Scenario ${c.items.indexOf(q) + 1} of ${c.items.length}`;
  document.getElementById('intro-title').textContent = q.name;
  document.getElementById('intro-next').onclick = () => setStage('task');
  setStage('intro');
  try {
    const res = await fetch(q.file.replace(/question\.md$/, 'intro.md'), { cache: 'no-store' });
    if (!res.ok) throw new Error(`HTTP ${res.status}`);
    const md = await res.text();
    if (mine === request) body.innerHTML = DOMPurify.sanitize(marked.parse(md));
  } catch {
    // A scenario without an intro opens on its task.
    if (mine === request) setStage('task');
  }
}

// Shown under a correct answer.
export function solvedActions() {
  const box = el('div', 'result-actions');
  const items = current.category.items;
  const next = items[items.indexOf(current) + 1];
  if (next) {
    const a = el('a', 'action primary', 'Next →');
    a.href = next.path;
    a.title = next.name;
    box.append(a);
  }
  const exit = el('a', 'action', 'Exit to main menu');
  exit.href = '/menu';
  box.append(exit);
  return box;
}

function resolve() {
  let path = location.pathname.replace(/\/+$/, '');
  // Links from before the exam was part of the URL: /helm/4
  if (categories.some((c) => c.exam.key === 'cka' && (`/cka${path}` === c.path || `/cka${path}`.startsWith(`${c.path}/`)))) {
    path = `/cka${path}`;
  }
  const question = questions.find((q) => q.path === path) ?? null;
  const category = categories.find((c) => c.path === path) ?? null;
  const exam = exams.find((e) => e.path === path && e.categories.length) ?? null;
  const canonical = question || category || exam ? path : '/menu';
  if (location.pathname !== canonical || location.hash) history.replaceState(null, '', canonical);
  return { question, category, exam };
}

function navigate(e) {
  const a = e.target.closest('a');
  if (!a || a.origin !== location.origin || a.target || e.defaultPrevented) return;
  if (e.button !== 0 || e.metaKey || e.ctrlKey || e.shiftKey || e.altKey) return;
  if (!a.matches('.back, .brand, .card, .crumbs a, .action')) return;
  e.preventDefault();
  if (a.pathname !== location.pathname) history.pushState(null, '', a.pathname);
  route();
}

function route() {
  const { question, category, exam } = resolve();
  const c = question ? question.category : category;

  // Show the right page first: listeners open terminals, which need a visible size.
  document.body.dataset.page = question ? 'scenario' : category ? 'category' : exam ? 'exam' : 'home';
  // One level up, also when the page was opened from a bookmark.
  document.getElementById('back').href = question ? c.path : category ? c.exam.path : '/menu';

  if (question) {
    setCrumbs([c.exam.label, c.exam.path], [c.label, c.path], [question.name]);
  } else if (category) {
    setCrumbs(['Exams', '/menu'], [c.exam.label, c.exam.path], [c.label]);
    renderCategory(category);
  } else if (exam) {
    setCrumbs(['Exams', '/menu'], [exam.label]);
    renderExam(exam);
  } else {
    setCrumbs();
    renderHome();
  }
  const name = question?.name ?? category?.label ?? exam?.label;
  document.title = name ? `${name} · kubedrill` : 'kubedrill';

  if (question === current) return;
  current = question;
  request++;
  listeners.forEach((fn) => fn(current));
  if (current) {
    loadText(current);
    loadIntro(current);
  }
}

function fail(title, text) {
  document.body.dataset.page = 'scenario';
  setStage('task');
  showMessage(title, text);
}

export async function initQuestions() {
  try {
    const res = await fetch('/questions/index.json', { cache: 'no-store' });
    if (!res.ok) throw new Error(`HTTP ${res.status}`);
    questions = await res.json();
  } catch (err) {
    fail('Could not load the question list', err.message);
    return;
  }
  if (!questions.length) {
    fail('No questions yet', 'Practice questions will appear here.');
    return;
  }
  categories = groupByCategory(questions);
  addEventListener('popstate', route);
  document.addEventListener('click', navigate);
  route();
}
