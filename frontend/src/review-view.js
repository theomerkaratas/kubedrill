import { app, router } from './state.js';
import { el, renderMenu, row } from './dom.js';
import { solved } from './store.js';
import { attempts } from './sessions.js';
import { ago, clampCount, DEFAULT_SESSION, MAX_SESSION, pick, select } from './review.js';

// Review: what was answered wrong and not solved since, newest first. Each is a question of the
// lists above (the first one with that id: a quiz question is also in the weekly schedule).
export const REVIEW = { key: 'review', label: 'Review', path: '/review' };
let reviewCount = DEFAULT_SESSION;

export function reviewEntries() {
  const byId = new Map();
  for (const q of app.questions) if (!q.category?.review && !byId.has(q.id)) byId.set(q.id, q);
  return select(attempts([...byId.keys()]), solved()).flatMap((e) => (byId.has(e.id) ? [{ ...e, q: byId.get(e.id) }] : []));
}

// The picked questions as one topic, at /review/session/<n>: multiple choice or hands-on, not both,
// because the two are different screens.
function startReview(entries) {
  app.questions = app.questions.filter((q) => !q.category?.review);
  app.categories = app.categories.filter((c) => !c.review);
  const path = '/review/session';
  const quiz = entries[0].q.type === 'quiz';
  const group = { label: 'Review session', path, legacy: path, exam: REVIEW, items: [], sim: false, quiz, review: true,
    listName: 'Review', listPath: REVIEW.path };
  group.items = entries.map(({ q }, n) => ({ ...q, category: group, topic: q.category.label, path: `${path}/${n + 1}` }));
  app.categories.push(group);
  app.questions.push(...group.items);
  if (quiz) for (const { id } of entries) app.retrying.add(id);
  router.open(group.items[0]);
}

export function renderReview() {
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
    node.addEventListener('click', () => app.retrying.add(q.id));
    return node;
  });
  renderMenu('Review', `${entries.length} ${entries.length === 1 ? 'question' : 'questions'} to try again, newest first.`, [
    ...(kinds.length ? [{ title: 'Practice session', rows: [form] }] : []), { title: 'To review', rows }]);
}
