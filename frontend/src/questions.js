import { marked } from 'marked';
import DOMPurify from 'dompurify';
import { mocks, openMock, closeMock } from './mock.js';
import { weekdays, weekSchedule } from './schedule.js';
import { attempts, describeAttempt, lastAttempt, noteAnswer, noteSolved, resetSessions, resultOf, sessions, visitTopic } from './sessions.js';
import { markSolved as storeSolved, saveAttempt, savedAnswers, setAliases, setAnswers, solvedSet } from './progress.js';
import { cleanAliases, renamedPaths } from './aliases.js';
import { ago, clampCount, DEFAULT_SESSION, MAX_SESSION, pick, select } from './review.js';

// Questions are loaded at runtime from /questions/index.json:
//   [{ "exam": "cka", "id": "helm-04-rollback", "title": "Helm: Roll back a broken release", "description": "..." }, ...]
// and the text of each one from /questions/<exam>/<category>/<id>/question.md
// CKA has one more level, like its menu: /questions/cka/scenarios/... and /questions/cka/exams/...
//
// An id is "<category>-<number>-<slug>" and must be unique across all exams.
// Routes:  /menu                    exams
//          /cka                     choose: scenarios or exam
//          /pca/questions           an exam made of multiple-choice questions has /questions where the others have /scenarios
//          /cka/scenarios           topics of an exam
//          /cka/scenarios/helm      scenario cards of a topic
//          /cka/scenarios/helm/4    one scenario
//          /cka/exam                exam simulators
//          /cka/exam/1/5            question 5 of simulator 1 (/cka/exam/1 opens the first)
//          /kcsa/exam/1             a multiple-choice exam
//          /cka/mobile              quiz questions, as a weekly schedule
//          /cka/mobile/week-1/monday/3   question 3 of that day
//          /cka/mobile/topics       the same questions by topic
//          /cka/mobile/helm/4       one of them, opened from its topic
const content = document.getElementById('task-content');
const menu = document.getElementById('menu');
const crumbs = document.getElementById('crumbs');

const exams = [
  { key: 'cka', label: 'CKA', name: 'Certified Kubernetes Administrator' },
  { key: 'ckad', label: 'CKAD', name: 'Certified Kubernetes Application Developer' },
  { key: 'cks', label: 'CKS', name: 'Certified Kubernetes Security Specialist' },
  { key: 'kcna', label: 'KCNA', name: 'Kubernetes and Cloud Native Associate' },
  { key: 'kcsa', label: 'KCSA', name: 'Kubernetes and Cloud Native Security Associate' },
  { key: 'pca', label: 'PCA', name: 'Prometheus Certified Associate' },
  { key: 'sc104', label: 'SC104', name: 'Developing Helm Charts' },
  { key: 'cnpa', label: 'CNPA', name: 'Certified Cloud Native Platform Engineering Associate' },
  { key: 'tf004', label: 'TF004', name: 'HashiCorp Certified: Terraform Associate (004)' },
  { key: 'lfcs', label: 'LFCS', name: 'Linux Foundation Certified System Administrator' },
  { key: 'lfca', label: 'LFCA', name: 'Linux Foundation Certified IT Associate' },
].map((exam) => ({ ...exam, path: `/${exam.key}`, scenariosPath: `/${exam.key}/scenarios`, questionsPath: `/${exam.key}/questions`, choice: false, examPath: `/${exam.key}/exam`, mobilePath: `/${exam.key}/mobile`, mobileTopicsPath: `/${exam.key}/mobile/topics`, categories: [], mobile: [], days: [] }));

let questions = [];
let categories = [];
let current = null;
let request = 0;
let openedAt = Date.now(); // when the open question was opened
const listeners = [];

export const currentQuestion = () => current;
export const onQuestionChange = (fn) => listeners.push(fn);
// Called when the task of a scenario is revealed: on "Next", or right away if it has no intro.
const startListeners = [];
export const onScenarioStart = (fn) => startListeners.push(fn);

function startTask() {
  setStage('task');
  startListeners.forEach((fn) => fn(current));
}

// Runs the open scenario again from its task: a new setup and a new clock.
export function restartScenario() {
  if (current) startTask();
}

// What is solved, the results, the sessions and the quiz answers are kept per account on the server
// (progress.js). The keys below are for what belongs to this browser and its lab cluster only.
let solvedKey = 'solved';
export function setUser(user) {
  solvedKey = `solved:${user.id}`;
  resetSessions();
}
export const userKey = (name) => `${solvedKey}:${name}`;

function preparedSet() {
  try { return new Set(JSON.parse(localStorage.getItem(`${solvedKey}:prepared`)) ?? []); } catch { return new Set(); }
}
export const wasPrepared = (id) => preparedSet().has(id);
export function markPrepared(id) {
  try { localStorage.setItem(`${solvedKey}:prepared`, JSON.stringify([...preparedSet().add(id)])); } catch {}
}
export function forgetPrepared() {
  try {
    localStorage.removeItem(`${solvedKey}:prepared`);
    // A new cluster also ends every exam attempt that was running in the old one.
    for (const key of Object.keys(localStorage)) {
      if (key.startsWith(`${solvedKey}:exam:`)) localStorage.removeItem(key);
    }
  } catch {}
}
export function forgetPreparedOf(items) {
  const left = preparedSet();
  for (const q of items) left.delete(q.id);
  try { localStorage.setItem(`${solvedKey}:prepared`, JSON.stringify([...left])); } catch {}
}

// An exam that is running, paused or not scored yet lives in the cluster.
export function examNeedsCluster() {
  try {
    return Object.keys(localStorage).some((key) => {
      if (!key.startsWith(`${solvedKey}:exam:`)) return false;
      const s = JSON.parse(localStorage.getItem(key));
      return s && (s.status !== 'ended' || !s.results);
    });
  } catch { return true; }
}
export function forgetPreparedMarks() {
  try { localStorage.removeItem(`${solvedKey}:prepared`); } catch {}
}

// Questions of an exam simulator marked to come back to.
function flagged() {
  try { return new Set(JSON.parse(localStorage.getItem(`${solvedKey}:flags`)) ?? []); } catch { return new Set(); }
}
function toggleFlag(id) {
  const flags = flagged();
  if (!flags.delete(id)) flags.add(id);
  try { localStorage.setItem(`${solvedKey}:flags`, JSON.stringify([...flags])); } catch {}
}

const solved = solvedSet;

// result: { minutes, score } of this completion, shown when a finished row is clicked.
export function markSolved(id, result) {
  storeSolved(id, result);
  noteSolved(id);
}

// A check of a hands-on question that ran and did not pass, for the Review view. `score` is
// { ok, total } (requirements met), or null when the check does not count them.
export function recordFailure(id, score) {
  saveAttempt(id, { at: Date.now(), ok: score?.ok ?? 0, total: score?.total ?? 0 });
}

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
  open.onclick = () => { dialog.close(); history.pushState(null, '', href); route(); };
  actions.append(close, open);
  dialog.append(actions);
  dialog.addEventListener('close', () => dialog.remove());
  dialog.addEventListener('click', (e) => { if (e.target === dialog) dialog.close(); });
  document.body.append(dialog);
  dialog.showModal();
}

// A finished row opens its numbers first; the dialog has a button for the item itself.
function withResult(node, title, lines) {
  node.addEventListener('click', (e) => {
    if (e.button !== 0 || e.metaKey || e.ctrlKey || e.shiftKey || e.altKey) return;
    e.preventDefault();
    showResultDialog(title, lines, node.getAttribute('href'));
  });
  return node;
}

function itemResult(q) {
  const r = resultOf(q.id);
  return r ? [`Completed in ${r.minutes} min`, `Score: ${r.score}`] : ['Completed. No time or score was recorded for this one.'];
}

// An exam whose questions are all multiple choice (KCNA, KCSA, PCA, CNPA) has questions, not
// scenarios, so its list lives at /<exam>/questions. /<exam>/scenarios still works.
const listName = (exam) => (exam.choice ? 'Questions' : 'Scenarios');
// What a topic is called in the list of sessions.
const topicArea = (c) => (c.mobile ? 'Quiz' : c.quiz ? 'Questions' : 'Scenarios');

function groupByCategory(all) {
  const groups = new Map();
  for (const exam of exams) {
    const own = all.filter((q) => q.exam === exam.key);
    exam.choice = own.length > 0 && own.every((q) => q.type === 'quiz');
    exam.scenariosPath = `/${exam.key}/${exam.choice ? 'questions' : 'scenarios'}`;
  }
  for (const q of all) {
    const exam = exams.find((e) => e.key === q.exam);
    const [, key, number] = q.id.match(/^(.+?)-(\d+)-/);
    // An exam with hands-on scenarios and multiple-choice questions (SC104) keeps both in one
    // topic folder: they are two groups, the questions listed at /<exam>/questions.
    const gkey = `${exam.key}/${key}${q.type === 'quiz' ? '/questions' : ''}`;
    if (!groups.has(gkey)) {
      const prefix = q.title.match(/^([^:]+): /);
      const label = prefix ? prefix[1] : key;
      const slug = label.toLowerCase().replace(/[^a-z0-9]+/g, '-');
      const sim = /^cka-sim-/.test(key);
      const path = sim
        ? `${exam.examPath}/${exam.categories.filter((c) => c.sim).length + 1}`
        : `${q.type === 'quiz' ? exam.questionsPath : exam.scenariosPath}/${slug}`;
      // The URL from before /scenarios, /questions and /exam existed. Old links and saved quiz answers use it.
      const quiz = q.type === 'quiz';
      const legacy = quiz && !exam.choice ? path : `${exam.path}/${slug}`;
      const group = { label, key, path, legacy, exam, items: [], sim, quiz,
        listName: quiz ? 'Questions' : 'Scenarios', listPath: quiz ? exam.questionsPath : exam.scenariosPath };
      groups.set(gkey, group);
      exam.categories.push(group);
    }
    const group = groups.get(gkey);
    q.category = group;
    const folder = q.exam === 'cka' ? `cka/${group.sim ? 'exams' : 'scenarios'}` : q.exam;
    q.file = `/questions/${folder}/${key}/${q.id}/question.md`;
    q.path = `${group.path}/${parseInt(number, 10)}`;
    q.name = q.title.startsWith(`${group.label}: `) ? q.title.slice(group.label.length + 2) : q.title;
    group.items.push(q);
  }
  return [...groups.values()];
}

// Certifications with quiz questions, in /questions/<exam>/quiz.json. Shown on every device.
const mobileExams = ['cka', 'ckad', 'sc104', 'pca', 'kcsa', 'kcna'];

function mobileMarkdown(item) {
  const code = item.code ? `\n\n\`\`\`bash\n${item.code}\n\`\`\`` : '';
  const options = item.options.map((text, n) => `- [${n === item.answer ? 'x' : ' '}] ${text}`);
  return `${item.text}${code}\n\n${options.join('\n')}\n\n---\n\n${item.why}`;
}

// They become ordinary multiple-choice topics, kept apart from the certification's
// scenarios. Loaded on every device, so the quiz shows on laptops as well as phones.
async function loadMobile() {
  await Promise.all(exams.filter((e) => mobileExams.includes(e.key)).map(async (exam) => {
    let data;
    try {
      const res = await fetch(`/questions/${exam.key}/quiz.json`, { cache: 'no-store' });
      if (!res.ok) return;
      data = await res.json();
    } catch { return; }
    for (const topic of data.topics) {
      const path = `${exam.mobilePath}/${topic.slug}`;
      const group = { label: topic.label, path, legacy: path, exam, items: [], sim: false, quiz: true, mobile: true };
      topic.questions.forEach((item, n) => group.items.push({
        id: `${exam.key}-mobile-${topic.slug}-${n + 1}`, exam: exam.key, type: 'quiz', category: group,
        path: `${path}/${n + 1}`, name: item.text, md: mobileMarkdown(item),
      }));
      exam.mobile.push(group);
      categories.push(group);
      questions.push(...group.items);
    }
    // The same questions again, dealt out over the weekdays. A question keeps its id,
    // so answering it counts in both places.
    for (const { week, day, items } of weekSchedule(exam.mobile)) {
      const path = `${exam.mobilePath}/week-${week}/${day.toLowerCase()}`;
      const group = { label: `Week ${week} · ${day}`, path, legacy: path, exam, sim: false, quiz: true, mobile: true, week, day };
      group.items = items.map((q, n) => ({ ...q, category: group, topic: q.category.label, path: `${path}/${n + 1}` }));
      exam.days.push(group);
      categories.push(group);
      questions.push(...group.items);
    }
  }));
}

function el(tag, className, text) {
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

function row({ href, tile, icon, title, description, meta, done, total, solvedMark, difficulty }) {
  const node = el(href ? 'a' : 'div', href ? 'row' : 'row soon');
  if (href) node.href = href;
  if (solvedMark) node.classList.add('solved');
  const text = el('span', 'row-text');
  const heading = el('span', 'row-title', title);
  if (difficulty) {
    heading.append(el('span', `difficulty ${difficulty}`, difficulty));
    node.dataset.difficulty = difficulty;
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

function renderMenu(title, subtitle, sections) {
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

function progress(items) {
  const done = solved();
  return items.filter((q) => done.has(q.id)).length;
}

const noun = (items) => (items.every((q) => q.type === 'quiz') ? 'questions' : 'scenarios');

function renderHome() {
  const waiting = reviewEntries().length;
  renderMenu('Choose a track', 'Hands-on labs, exam simulators and practice questions.', [{
    grid: 2,
    rows: [...exams.map((exam) => {
      const items = exam.categories.flatMap((c) => c.items);
      if (!items.length) return row({ tile: exam.label, title: exam.name || exam.label, meta: 'Coming soon' });
      const done = progress(items);
      return row({ href: exam.path, tile: exam.label, title: exam.name || exam.label,
        meta: `${done} / ${items.length} ${noun(items)}`, done, total: items.length });
    }), row({ href: '/review', icon: 'questions', title: 'Review', description: 'Questions and tasks you got wrong, to try again',
      meta: waiting ? `${waiting} to review` : 'All clear' })],
  }]);
}

// Review: what was answered wrong and not solved since, newest first. Each is a question of the
// lists above (the first one with that id: a quiz question is also in the weekly schedule).
const REVIEW = { key: 'review', label: 'Review', path: '/review' };
const retrying = new Set(); // questions opened from Review: shown unanswered, the old answer kept until a new one
let reviewCount = DEFAULT_SESSION;

function reviewEntries() {
  const byId = new Map();
  for (const q of questions) if (!q.category?.review && !byId.has(q.id)) byId.set(q.id, q);
  return select(attempts([...byId.keys()]), solved()).flatMap((e) => (byId.has(e.id) ? [{ ...e, q: byId.get(e.id) }] : []));
}

// The picked questions as one topic, at /review/session/<n>: multiple choice or hands-on, not both,
// because the two are different screens.
function startReview(entries) {
  questions = questions.filter((q) => !q.category?.review);
  categories = categories.filter((c) => !c.review);
  const path = '/review/session';
  const quiz = entries[0].q.type === 'quiz';
  const group = { label: 'Review session', path, legacy: path, exam: REVIEW, items: [], sim: false, quiz, review: true,
    listName: 'Review', listPath: REVIEW.path };
  group.items = entries.map(({ q }, n) => ({ ...q, category: group, topic: q.category.label, path: `${path}/${n + 1}` }));
  categories.push(group);
  questions.push(...group.items);
  if (quiz) for (const { id } of entries) retrying.add(id);
  openQuestion(group.items[0]);
}

function renderReview() {
  const entries = reviewEntries();
  if (!entries.length) {
    const empty = el('div', 'review-empty');
    const home = el('a', 'action', 'Back to the tracks');
    home.href = '/menu';
    empty.append(el('h2', '', 'Nothing to review'),
      el('p', '', 'Everything you have tried is right so far. Wrong answers and tasks that did not pass show up here, newest first, so you can try them again.'),
      home);
    renderMenu('Review', 'Questions to try again.', [{ rows: [empty] }]);
    return;
  }
  const form = el('form', 'review-controls');
  const label = el('label', '', `Questions in a session (up to ${MAX_SESSION})`);
  const input = el('input');
  Object.assign(input, { type: 'number', min: 1, max: MAX_SESSION, step: 1, value: String(reviewCount) });
  label.append(input);
  form.append(label);
  // A session is all multiple choice or all hands-on; with both waiting, you choose. Exam tasks are
  // only retried one by one, from the list: they belong to their simulator's cluster.
  const kinds = [['quiz', 'Multiple choice', entries.filter((e) => e.q.type === 'quiz')],
    ['lab', 'Hands-on', entries.filter((e) => e.q.type !== 'quiz' && !e.q.category.sim)]].filter(([, , list]) => list.length);
  let kind = null;
  if (kinds.length > 1) {
    const choose = el('label', '', 'Kind');
    kind = el('select');
    kind.append(...kinds.map(([value, name, list]) => Object.assign(el('option', '', `${name} (${list.length})`), { value })));
    choose.append(kind);
    form.append(choose);
  }
  const start = el('button', 'action primary', 'Start session');
  start.type = 'submit';
  form.append(start);
  form.onsubmit = (e) => {
    e.preventDefault();
    reviewCount = clampCount(input.value);
    const [, , list] = kinds.find(([value]) => !kind || value === kind.value);
    startReview(pick(list, reviewCount));
  };
  const rows = entries.map(({ q, kind, at, ok, total }) => {
    const text = q.name.length > 140 ? `${q.name.slice(0, 137)}...` : q.name;
    const node = row({ href: q.path, icon: 'questions', title: text,
      description: [q.category.exam.label, q.category.label, ago(at)].filter(Boolean).join(' · '),
      meta: kind === 'partial' ? `Partly passed ${ok} / ${total}` : q.type === 'quiz' ? 'Wrong' : 'Not passed' });
    node.addEventListener('click', () => retrying.add(q.id));
    return node;
  });
  renderMenu('Review', `${entries.length} ${entries.length === 1 ? 'question' : 'questions'} to try again, newest first.`, [
    ...(kinds.length ? [{ title: 'Practice session', rows: [form] }] : []), { title: 'To review', rows }]);
}

function categoryRow(c, i) {
  const done = progress(c.items);
  // A simulator is one screen, so it opens on its first question instead of a list.
  const node = row({ href: c.sim ? c.items[0].path : c.path, tile: String(i + 1).padStart(2, '0'), title: c.label,
    description: c.sim ? `${c.items.length} tasks · 2 hours` : '',
    meta: `${done} / ${c.items.length}`, done, total: c.items.length });
  const attempt = c.sim && lastAttempt(c.exam.key, `Simulator ${c.label.replace(/^.*\s/, '')}`);
  return attempt ? withResult(node, c.label, [describeAttempt(attempt)]) : node;
}

// The two ways into a certification: its scenarios by topic, or a timed exam.
function renderExam(exam) {
  const topics = exam.categories.filter((c) => !c.sim && c.quiz === exam.choice);
  const items = topics.flatMap((c) => c.items);
  const asked = exam.choice ? [] : exam.categories.filter((c) => c.quiz);
  const askedItems = asked.flatMap((c) => c.items);
  const sims = exam.categories.filter((c) => c.sim);
  const mock = mocks[exam.key];
  const done = progress(items);
  // Like the other rows, the exam has a count and a bar: tasks solved in the simulators, or attempts of the timed exam.
  const simItems = sims.flatMap((c) => c.items);
  const attempts = sessions({ examKey: exam.key, area: 'Exam' }).length;
  const examCount = mock
    ? { meta: `${attempts} attempt${attempts === 1 ? '' : 's'}`, done: Math.min(attempts, 1), total: 1 }
    : { meta: `${progress(simItems)} / ${simItems.length}`, done: progress(simItems), total: simItems.length };
  renderMenu(exam.label, exam.name, [{ grid: true, rows: [
    row({ href: exam.scenariosPath, icon: exam.choice ? 'questions' : 'scenarios', title: listName(exam),
      description: `${items.length} ${noun(items)} in ${topics.length} topics`,
      meta: `${done} / ${items.length}`, done, total: items.length }),
    mock
      ? ((node, attempt) => (attempt ? withResult(node, 'Exam', [describeAttempt(attempt)]) : node))(
        row({ href: `${exam.examPath}/1`, icon: 'exam', title: 'Exam',
          description: `${mock.questions} multiple-choice questions · ${mock.minutes} minutes · ${mock.passing}% to pass`, ...examCount }),
        lastAttempt(exam.key, 'Exam'))
      : sims.length
        ? row({ href: exam.examPath, icon: 'exam', title: 'Exam',
            description: `${sims.length} exam simulator${sims.length === 1 ? '' : 's'} · 2 hours each`, ...examCount })
        : row({ icon: 'exam', title: 'Exam', description: 'No exam simulator yet', meta: 'Coming soon' }),
    ...(exam.mobile.length ? [mobileRow(exam)] : []),
    ...(asked.length ? [row({ href: exam.questionsPath, icon: 'questions', title: 'Questions',
      description: `${askedItems.length} questions in ${asked.length} topics`,
      meta: `${progress(askedItems)} / ${askedItems.length}`, done: progress(askedItems), total: askedItems.length })] : []),
  ] }]);
}

function mobileRow(exam) {
  const all = exam.mobile.flatMap((c) => c.items);
  const done = progress(all);
  return row({ href: exam.mobilePath, icon: 'quiz', title: 'Quiz',
    description: `${all.length} quick questions in ${exam.mobile.length} topics, no terminal needed`,
    meta: `${done} / ${all.length}`, done, total: all.length });
}

function renderMobile(exam) {
  // "Today" is this weekday in the first week that isn't finished yet.
  const week = (exam.days.find((d) => progress(d.items) < d.items.length) ?? exam.days[0]).week;
  const today = weekdays[new Date().getDay() - 1];
  const weeks = [...new Set(exam.days.map((d) => d.week))];
  renderMenu(`${exam.label} Quiz`, 'One question from every topic, each weekday.', [
    ...weeks.map((n) => ({ title: `Week ${n}`, grid: true, rows: exam.days.filter((d) => d.week === n).map((d) => {
      const done = progress(d.items);
      const isToday = n === week && d.day === today;
      const node = row({ href: d.path, tile: done === d.items.length ? '✓' : d.day.slice(0, 2),
        title: d.day, description: isToday ? `Today · ${d.items.length} questions` : `${d.items.length} questions`,
        meta: `${done} / ${d.items.length}`, done, total: d.items.length, solvedMark: done === d.items.length });
      if (isToday) node.classList.add('today');
      return node;
    }) })),
    { title: 'Or pick a subject', grid: true, rows: [row({ href: exam.mobileTopicsPath, icon: 'quiz', title: 'By topic',
      description: `All ${exam.mobile.length} topics` })] },
  ]);
}

function renderMobileTopics(exam) {
  renderMenu(`${exam.label} Quiz topics`, exam.name, [{ grid: true, rows: exam.mobile.map(categoryRow) }]);
}

function renderScenarios(exam, quiz = exam.choice) {
  renderMenu(`${exam.label} ${quiz ? 'Questions' : 'Scenarios'}`, exam.name,
    [{ grid: true, rows: exam.categories.filter((c) => !c.sim && c.quiz === quiz).map(categoryRow) }]);
}

function renderSims(exam) {
  renderMenu(`${exam.label} Exams`, exam.name,
    [{ grid: true, rows: exam.categories.filter((c) => c.sim).map(categoryRow) }]);
}

const LEVELS = ['easy', 'medium', 'hard'];

// "Show: All / Easy / Medium / Hard" above a list of scenarios. The choice is kept per account.
function levelFilter(items, rows) {
  const key = userKey('difficulty');
  const bar = el('div', 'levels');
  bar.setAttribute('role', 'group');
  bar.setAttribute('aria-label', 'Difficulty');
  const buttons = [];
  const apply = (level) => {
    try { localStorage.setItem(key, level); } catch {}
    buttons.forEach((b) => b.setAttribute('aria-pressed', String(b.dataset.level === level)));
    rows.forEach((r) => { r.hidden = level !== 'all' && r.dataset.difficulty !== level; });
  };
  for (const level of ['all', ...LEVELS]) {
    const n = level === 'all' ? items.length : items.filter((q) => q.difficulty === level).length;
    if (!n && level !== 'all') continue;
    const b = el('button', 'level', `${level === 'all' ? 'All' : level[0].toUpperCase() + level.slice(1)} ${n}`);
    b.type = 'button';
    b.dataset.level = level;
    b.onclick = () => apply(level);
    buttons.push(b);
    bar.append(b);
  }
  let saved = 'all';
  try { saved = localStorage.getItem(key) || 'all'; } catch {}
  apply(buttons.some((b) => b.dataset.level === saved) ? saved : 'all');
  return bar;
}

function renderCategory(c) {
  const done = solved();
  const rows = c.items.map((q, i) => {
    const node = row({ href: q.path, tile: done.has(q.id) ? '✓' : String(i + 1).padStart(2, '0'),
      title: q.name, description: q.description, solvedMark: done.has(q.id), difficulty: q.difficulty });
    return done.has(q.id) ? withResult(node, q.name, itemResult(q)) : node;
  });
  renderMenu(c.label, `${c.items.length} ${noun(c.items)} · ${progress(c.items)} solved`, [{ grid: 2, rows }]);
  // Only lists of scenarios with levels get the filter.
  if (c.items.some((q) => q.difficulty)) menu.querySelector('.menu-head').append(levelFilter(c.items, rows));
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
  document.getElementById('intro-next').onclick = startTask;
  setStage('intro');
  try {
    const res = await fetch(q.file.replace(/question\.md$/, 'intro.md'), { cache: 'no-store' });
    if (!res.ok) throw new Error(`HTTP ${res.status}`);
    const md = await res.text();
    if (mine === request) body.innerHTML = DOMPurify.sanitize(marked.parse(md));
  } catch {
    // A scenario without an intro opens on its task.
    if (mine === request) startTask();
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

// questions/manifest.json says which questions were renamed. Without it (an older pack, or the
// request failing) nothing is renamed.
let renamed = new Map(); // the URL a renamed question used to have -> its URL now
async function loadAliases() {
  try {
    const res = await fetch('/questions/manifest.json', { cache: 'no-store' });
    if (!res.ok) return;
    const aliases = cleanAliases((await res.json()).aliases);
    setAliases(aliases);
    renamed = renamedPaths(aliases, categories, (id) => questions.find((q) => q.id === id));
  } catch {}
}

function resolve() {
  let path = location.pathname.replace(/\/+$/, '');
  // A renamed question's old link, unless the old path is somebody's now.
  if (renamed.has(path) && !questions.some((q) => q.path === path)) path = renamed.get(path);
  const within = (p, base) => p === base || p.startsWith(`${base}/`);
  // Links from before the exam was part of the URL: /helm/4
  if (categories.some((c) => c.exam.key === 'cka' && within(`/cka${path}`, c.legacy))) {
    path = `/cka${path}`;
  }
  // Multiple-choice exams used to list their questions under /scenarios.
  const old = exams.find((e) => e.choice && within(path, `/${e.key}/scenarios`));
  if (old) path = `${old.scenariosPath}${path.slice(`/${old.key}/scenarios`.length)}`;
  // Links from before /scenarios and /exam: /cka/helm/4
  const moved = categories.find((c) => within(path, c.legacy));
  if (moved) path = moved.path + path.slice(moved.legacy.length);
  // A certification with a single multiple-choice exam has nothing to list.
  const single = exams.find((e) => mocks[e.key] && e.examPath === path);
  if (single) path = `${path}/1`;
  let category = categories.find((c) => c.path === path) ?? null;
  if (category?.sim) {
    path = category.items[0].path;
    category = null;
  }
  // A multiple-choice topic is one screen too: it opens where you left off.
  if (category?.quiz) {
    const answers = quizAnswers(category);
    const done = solved();
    path = (category.items.find((q) => !(q.id in answers) && !done.has(q.id)) ?? category.items[0]).path;
    category = null;
  }
  // A review session is not kept: after a reload its links lead back to the list.
  if (path.startsWith('/review/') && !questions.some((q) => q.path === path)) path = '/review';
  const question = questions.find((q) => q.path === path) ?? null;
  const review = path === '/review';
  const exam = exams.find((e) => e.path === path && e.categories.length) ?? null;
  const mock = exams.find((e) => mocks[e.key] && e.categories.length && `${e.examPath}/1` === path) ?? null;
  const scenarios = exams.find((e) => e.scenariosPath === path && e.categories.some((c) => !c.sim && c.quiz === e.choice)) ?? null;
  const questionsList = exams.find((e) => !e.choice && e.questionsPath === path && e.categories.some((c) => c.quiz)) ?? null;
  const sims = exams.find((e) => e.examPath === path && e.categories.some((c) => c.sim)) ?? null;
  const mobile = exams.find((e) => e.mobilePath === path && e.mobile.length) ?? null;
  const mobileTopics = exams.find((e) => e.mobileTopicsPath === path && e.mobile.length) ?? null;
  const canonical = question || category || review || exam || mock || scenarios || questionsList || sims || mobile || mobileTopics ? path : '/menu';
  if (location.pathname !== canonical || location.hash) history.replaceState(null, '', canonical);
  return { question, category, exam, mock, scenarios, questionsList, sims, mobile, mobileTopics, review };
}

function navigate(e) {
  const a = e.target.closest('a');
  if (!a || a.origin !== location.origin || a.target || e.defaultPrevented) return;
  if (e.button !== 0 || e.metaKey || e.ctrlKey || e.shiftKey || e.altKey) return;
  if (!a.matches('.back, .brand, .row, .crumbs a, .action')) return;
  e.preventDefault();
  // Leaving a scenario or an exam task deletes its environment.
  if (a.matches('.back') && current && !current.category.quiz
    && !confirm('Exit this scenario? Its environment is deleted and your progress in it is lost.')) return;
  if (a.pathname !== location.pathname) history.pushState(null, '', a.pathname);
  route();
}

function route() {
  const { question, category, exam, mock, scenarios, questionsList, sims, mobile, mobileTopics, review } = resolve();
  const c = question ? question.category : category;

  // Show the right page first: listeners open terminals, which need a visible size.
  document.body.dataset.page = question ? 'scenario' : category ? 'category' : exam || scenarios || questionsList || sims || mobile || mobileTopics || review ? 'exam' : mock ? 'mock' : 'home';
  document.body.dataset.kind = question ? (question.type ?? (c.sim ? 'sim' : 'lab')) : '';
  // One level up, also when the page was opened from a bookmark.
  document.getElementById('back').href = question ? (c.sim ? c.exam.examPath : c.review ? REVIEW.path : c.quiz ? topicsPath(c) : c.path)
    : category ? c.listPath : mobileTopics?.mobilePath ?? (scenarios || questionsList || sims || mock || mobile)?.path ?? '/menu';
  // On an exam screen (an exam simulator task or a timed exam) the way out is called Exit.
  document.getElementById('back').textContent = (question && !c.quiz) || mock ? '← Exit' : '← Back';
  if (!mock) closeMock();
  if (question && !c.sim) {
    visitTopic({ id: c.path, examKey: c.exam.key, exam: c.exam.label, area: topicArea(c), topic: c.label,
      ids: c.items.map((item) => item.id), total: c.items.length });
  }

  if (question && c.review) {
    setCrumbs(['Exams', '/menu'], ['Review', REVIEW.path], [c.label]);
  } else if (question && (c.sim || c.quiz)) {
    setCrumbs([c.exam.label, c.exam.path], c.sim ? ['Exam', c.exam.examPath] : [c.mobile ? 'Quiz' : c.listName, topicsPath(c)], [c.label]);
  } else if (question) {
    setCrumbs([c.exam.label, c.exam.path], [c.listName, c.listPath], [c.label, c.path], [question.name]);
  } else if (category) {
    setCrumbs(['Exams', '/menu'], [c.exam.label, c.exam.path], [c.listName, c.listPath], [c.label]);
    renderCategory(category);
  } else if (scenarios) {
    setCrumbs(['Exams', '/menu'], [scenarios.label, scenarios.path], [listName(scenarios)]);
    renderScenarios(scenarios);
  } else if (questionsList) {
    setCrumbs(['Exams', '/menu'], [questionsList.label, questionsList.path], ['Questions']);
    renderScenarios(questionsList, true);
  } else if (sims) {
    setCrumbs(['Exams', '/menu'], [sims.label, sims.path], ['Exam']);
    renderSims(sims);
  } else if (mobile) {
    setCrumbs(['Exams', '/menu'], [mobile.label, mobile.path], ['Quiz']);
    renderMobile(mobile);
  } else if (mobileTopics) {
    setCrumbs(['Exams', '/menu'], [mobileTopics.label, mobileTopics.path], ['Quiz', mobileTopics.mobilePath], ['Topics']);
    renderMobileTopics(mobileTopics);
  } else if (review) {
    setCrumbs(['Exams', '/menu'], ['Review']);
    renderReview();
  } else if (exam) {
    setCrumbs(['Exams', '/menu'], [exam.label]);
    renderExam(exam);
  } else if (mock) {
    setCrumbs(['Exams', '/menu'], [mock.label, mock.path], ['Exam']);
    openMock(mock, solvedKey);
  } else {
    setCrumbs();
    renderHome();
  }
  const name = (question && c.quiz ? c.label : question?.name) ?? category?.label ?? exam?.label
    ?? (review && 'Review') ?? (mobile && `${mobile.label} Quiz`) ?? (mobileTopics && `${mobileTopics.label} Quiz topics`) ?? (scenarios && `${scenarios.label} ${listName(scenarios)}`) ?? (questionsList && `${questionsList.label} Questions`) ?? (sims && `${sims.label} Exams`) ?? (mock && `${mock.label} Exam`);
  document.title = name ? `${name} · kubedrill` : 'kubedrill';

  if (question === current) return;
  // Moving between the questions of one simulator stays on the same screen, with the same terminals.
  const sameExam = Boolean(question && c.sim && current?.category === c);
  current = question;
  openedAt = Date.now();
  request++;
  listeners.forEach((fn) => fn(current, sameExam));
  if (current) {
    if (current.type === 'quiz') return loadQuiz(current);
    loadText(current);
    if (c.sim) {
      renderSimNav(current);
      request++;
      startTask();
      loadText(current);
    } else {
      loadIntro(current);
    }
  }
}

// Exam simulators: jump between the tasks of the exam.
function renderSimNav(q) {
  document.getElementById('sim-title').textContent = `${q.category.exam.label} Simulator ${q.category.label.replace(/^.*\s/, '')}`;
  const flags = flagged();
  const flag = document.getElementById('flag');
  flag.setAttribute('aria-pressed', String(flags.has(q.id)));
  flag.textContent = flags.has(q.id) ? '⚑ Flagged' : '⚑ Flag this';
  flag.onclick = () => {
    toggleFlag(q.id);
    renderSimNav(q);
  };
  const items = q.category.items;
  const i = items.indexOf(q);
  const link = (to, text, label) => {
    const a = el(to ? 'a' : 'span', 'action sim-step', text);
    if (to) a.href = to.path;
    a.setAttribute('aria-label', label);
    return a;
  };
  const select = el('select');
  const done = solved();
  select.append(...items.map((item, n) => {
    const o = el('option', '', `Question ${n + 1}${flags.has(item.id) ? ' ⚑' : ''}${done.has(item.id) ? '  ✓' : ''}`);
    o.value = item.path;
    o.selected = item === q;
    return o;
  }));
  select.onchange = () => {
    history.pushState(null, '', select.value);
    route();
  };
  select.setAttribute('aria-label', 'Question');
  document.getElementById('sim-nav').replaceChildren(select);
  // Previous and Next sit around "Flag this", where the hand is after finishing a task.
  const actions = flag.parentElement;
  actions.querySelectorAll('.sim-step').forEach((step) => step.remove());
  actions.prepend(link(items[i - 1], '←', 'Previous question'));
  actions.append(link(items[i + 1], 'Next →', 'Next question'));
}

export function refreshSimNav() {
  if (current?.category.sim) renderSimNav(current);
}

export function openQuestion(q) {
  if (location.pathname !== q.path) history.pushState(null, '', q.path);
  route();
}

// Multiple choice. A topic is one view: Previous / Next move through its questions,
// and the chosen answers are kept until "Start over".
const topicsPath = (c) => (c.day ? c.exam.mobilePath : c.mobile ? c.exam.mobileTopicsPath : c.listPath);
const quizIds = (c) => c.items.map((item) => item.id);
const quizAnswers = (c) => savedAnswers(quizIds(c));
// `answers` is the whole new set of this topic's answers: one that is missing is removed.
const saveQuizAnswers = (c, answers) => setAnswers(quizIds(c), answers);

function goToQuestion(q) {
  // Replaced, not pushed: the browser's Back leaves the quiz instead of undoing each Next.
  history.replaceState(null, '', q.path);
  if (q === current) loadQuiz(q);
  else route();
}

function quizButton(text, className, onclick) {
  const b = el('button', className, text);
  b.type = 'button';
  b.onclick = onclick;
  return b;
}

// The question text, "- [ ]" / "- [x]" options, then "---" and the explanation.
async function loadQuiz(q) {
  const box = document.getElementById('quiz');
  const mine = ++request;
  if (box.dataset.topic !== q.category.path) box.replaceChildren();
  box.dataset.topic = q.category.path;
  let md = q.md;
  if (md == null) try {
    const res = await fetch(q.file, { cache: 'no-store' });
    if (!res.ok) throw new Error(`HTTP ${res.status}`);
    md = await res.text();
  } catch (err) {
    if (mine === request) box.replaceChildren(el('p', 'quiz-error', `Could not load this question: ${err.message}`));
    return;
  }
  if (mine !== request) return;
  const option = /^- \[( |x)\] (.*)$/gm;
  const [body, explanation = ''] = md.split(/^---$/m);
  const options = [...body.matchAll(option)].map((m) => ({ correct: m[1] === 'x', text: m[2] }));
  const c = q.category;
  const items = c.items;
  const i = items.indexOf(q);
  const card = el('div', 'quiz-card');
  const steps = el('nav', 'quiz-steps');
  steps.setAttribute('aria-label', 'Questions');
  const drawSteps = () => {
    const answers = quizAnswers(c);
    steps.replaceChildren(...items.map((item, n) => {
      const a = answers[item.id];
      const b = quizButton(String(n + 1), a ? (a.correct ? 'ok' : 'bad') : '', () => goToQuestion(item));
      if (item === q) b.setAttribute('aria-current', 'step');
      return b;
    }));
  };
  const text = el('div', 'quiz-text');
  text.innerHTML = DOMPurify.sanitize(marked.parse(body.replace(option, '')));
  const list = el('div', 'quiz-options');
  const after = el('div', 'quiz-after');
  after.hidden = true;
  const reveal = (chosen) => {
    [...list.children].forEach((x, k) => {
      x.disabled = true;
      if (options[k].correct) x.classList.add('correct');
      else if (options[k].text === chosen.text) x.classList.add('wrong');
    });
    const why = el('div');
    why.innerHTML = DOMPurify.sanitize(marked.parse(explanation));
    after.replaceChildren(el('strong', chosen.correct ? 'ok' : 'bad', chosen.correct ? 'Correct' : 'Not quite'), why);
    if (!chosen.correct) {
      after.append(quizButton('Try again', 'quiz-retry', () => {
        const answers = quizAnswers(c);
        delete answers[q.id];
        saveQuizAnswers(c, answers);
        loadQuiz(q);
      }));
    }
    after.hidden = false;
  };
  options.forEach((o, n) => {
    const b = quizButton('', 'quiz-option', () => {
      saveQuizAnswers(c, { ...quizAnswers(c), [q.id]: { text: o.text, correct: o.correct } });
      if (o.correct) markSolved(q.id, { minutes: Math.max(1, Math.round((Date.now() - openedAt) / 60000)), score: '1 / 1 correct' });
      noteAnswer(q.id);
      retrying.delete(q.id);
      drawSteps();
      reveal(o);
    });
    const label = el('span');
    label.innerHTML = DOMPurify.sanitize(marked.parseInline(o.text));
    b.append(el('span', 'row-tile', 'ABCDEF'[n]), label);
    list.append(b);
  });
  const nav = el('div', 'quiz-nav');
  const prev = quizButton('← Previous', '', () => goToQuestion(items[i - 1]));
  prev.disabled = i === 0;
  nav.append(prev, i < items.length - 1
    ? quizButton('Next →', 'primary', () => goToQuestion(items[i + 1]))
    : quizButton('See results', 'primary', () => showQuizResults(q)));
  card.append(
    el('p', 'quiz-kicker', `${c.exam.label} · ${c.label} · ${q.topic ? `${q.topic} · ` : ''}Question ${i + 1} of ${items.length}`),
    steps, text, list, after, nav);
  drawSteps();
  const saved = quizAnswers(c)[q.id];
  if (saved && !retrying.has(q.id) && options.some((o) => o.text === saved.text)) reveal(saved);
  box.replaceChildren(card);
  box.scrollTop = 0;
  steps.querySelector('[aria-current]')?.scrollIntoView({ block: 'nearest' });
}

function showQuizResults(q) {
  request++;
  const c = q.category;
  const saved = quizAnswers(c);
  const answers = c.items.filter((item) => item.id in saved).map((item) => saved[item.id]);
  const right = answers.filter((a) => a.correct).length;
  const open = c.items.length - answers.length;
  const card = el('div', 'quiz-card quiz-results');
  card.append(
    el('p', 'quiz-kicker', `${c.exam.label} · ${c.label}`),
    el('h1', '', `${right} of ${c.items.length} correct`),
    el('p', 'quiz-summary', `${answers.length - right} wrong · ${open} not answered`));
  const nav = el('div', 'quiz-nav');
  const back = el('a', 'action', c.day ? 'Back to schedule' : 'Back to topics');
  back.href = topicsPath(c);
  nav.append(
    quizButton('Review answers', '', () => goToQuestion(c.items[0])),
    quizButton('Start over', '', () => {
      const left = quizAnswers(c);
      for (const item of c.items) delete left[item.id];
      saveQuizAnswers(c, left);
      goToQuestion(c.items[0]);
    }),
    back);
  card.append(nav);
  const box = document.getElementById('quiz');
  box.replaceChildren(card);
  box.scrollTop = 0;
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
  await loadMobile();
  await loadAliases();
  addEventListener('popstate', route);
  document.addEventListener('click', navigate);
  route();
}
