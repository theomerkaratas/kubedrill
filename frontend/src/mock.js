import { marked } from 'marked';
import DOMPurify from 'dompurify';
import { addExam } from './sessions.js';

// Multiple-choice exams, laid out like the Linux Foundation's exam screen: one question at a
// time with Previous / Next and "Flag for review", a review screen with "Finish Exam", and no
// feedback until the exam is over.
export const mocks = {
  kcsa: { questions: 60, minutes: 90, passing: 75 },
};

const root = document.getElementById('mock');
let ctx = null; // { exam, config, items, key }
let state = null; // { ids, answers, flags, at, view, endsAt, finishedAt }
let texts = new Map();
let visit = 0;

function el(tag, className, text) {
  const node = document.createElement(tag);
  if (className) node.className = className;
  if (text != null) node.textContent = text;
  return node;
}

function button(text, className, onclick) {
  const b = el('button', className, text);
  b.type = 'button';
  b.onclick = onclick;
  return b;
}

function markdown(text, inline = false) {
  const node = el(inline ? 'span' : 'div');
  node.innerHTML = DOMPurify.sanitize(inline ? marked.parseInline(text) : marked.parse(text));
  return node;
}

function save() {
  try {
    if (state) localStorage.setItem(ctx.key, JSON.stringify(state));
    else localStorage.removeItem(ctx.key);
  } catch {}
}

function parse(md) {
  const option = /^- \[( |x)\] (.*)$/gm;
  const [body, explanation = ''] = md.split(/^---$/m);
  const options = [...body.matchAll(option)].map((m) => ({ correct: m[1] === 'x', text: m[2] }));
  return { text: body.replace(option, ''), options, explanation };
}

function shuffled(list) {
  const out = [...list];
  for (let i = out.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [out[i], out[j]] = [out[j], out[i]];
  }
  return out;
}

export function closeMock() {
  visit++;
  ctx = null;
}

export async function openMock(exam, userKey) {
  const key = `${userKey}:mock:${exam.key}`;
  if (ctx?.key === key) return;
  const mine = ++visit;
  const items = exam.categories.flatMap((c) => c.items);
  ctx = { exam, config: mocks[exam.key], items, key };
  root.replaceChildren(el('p', 'mock-note', 'Loading the exam...'));
  try {
    const loaded = await Promise.all(items.map(async (q) => {
      const res = await fetch(q.file, { cache: 'no-store' });
      if (!res.ok) throw new Error(`${q.file}: HTTP ${res.status}`);
      return [q.id, parse(await res.text())];
    }));
    if (mine !== visit) return;
    texts = new Map(loaded);
  } catch (err) {
    if (mine !== visit) return;
    ctx = null;
    root.replaceChildren(el('p', 'mock-note', `Could not load the exam: ${err.message}`));
    return;
  }
  try { state = JSON.parse(localStorage.getItem(key)); } catch { state = null; }
  if (state && !state.ids?.every((id) => texts.has(id))) state = null;
  render();
}

function start() {
  const ids = shuffled(ctx.items.map((q) => q.id)).slice(0, ctx.config.questions);
  state = { ids, answers: {}, flags: {}, at: 0, view: 'item',
    endsAt: Date.now() + ctx.config.minutes * 60000, finishedAt: null };
  save();
  render();
}

function go(view, at = state.at) {
  Object.assign(state, { view, at });
  save();
  render();
}

function finish() {
  state.finishedAt = Math.min(Date.now(), state.endsAt);
  go('result');
}

function clock() {
  const s = Math.max(0, Math.ceil((state.endsAt - Date.now()) / 1000));
  return [s / 3600, (s / 60) % 60, s % 60].map((n) => String(Math.floor(n)).padStart(2, '0')).join(':');
}

setInterval(() => {
  if (!ctx || !state || state.finishedAt) return;
  if (Date.now() >= state.endsAt) return finish();
  const timer = root.querySelector('.mock-timer');
  if (timer) timer.textContent = clock();
}, 500);

function flagSwitch(id, label) {
  const wrap = el('label', 'mock-flag');
  const input = el('input');
  input.type = 'checkbox';
  input.checked = Boolean(state.flags[id]);
  input.onchange = () => {
    state.flags[id] = input.checked;
    save();
    wrap.closest('.mock-tile')?.classList.toggle('flagged', input.checked);
  };
  wrap.append(input, el('i'), el('span', '', label));
  return wrap;
}

function renderStart() {
  const { exam, config } = ctx;
  const card = el('div', 'mock-card mock-start');
  card.append(el('h1', '', `${exam.label} Exam`), el('p', 'mock-sub', exam.name));
  const facts = el('ul');
  facts.append(
    el('li', '', `${config.questions} multiple-choice questions, in random order`),
    el('li', '', `${config.minutes} minutes. The timer does not pause, also not if you leave the page`),
    el('li', '', `${config.passing}% or more to pass`),
    el('li', '', 'You can flag questions and change answers until you press Finish Exam'),
    el('li', '', 'Correct answers and explanations are shown only after you finish'));
  card.append(facts, button('Start exam', 'primary', start));
  return [card];
}

function renderItem() {
  const id = state.ids[state.at];
  const q = texts.get(id);
  const last = state.at === state.ids.length - 1;
  const bar = el('div', 'mock-progress');
  bar.append(el('i'));
  bar.firstChild.style.width = `${(100 * (state.at + 1)) / state.ids.length}%`;
  const head = el('div', 'mock-head');
  head.append(el('strong', '', `${ctx.exam.label} Exam`), el('span', 'mock-timer', clock()));
  const card = el('div', 'mock-card');
  const top = el('div', 'mock-top');
  top.append(el('strong', '', `Question: ${state.at + 1} of ${state.ids.length}`), flagSwitch(id, 'Flag for review'));
  const options = el('div', 'mock-options');
  q.options.forEach((o, n) => {
    const label = el('label');
    const input = el('input');
    input.type = 'radio';
    input.name = 'mock-answer';
    input.checked = state.answers[id] === n;
    input.onchange = () => {
      state.answers[id] = n;
      save();
    };
    label.append(input, markdown(o.text, true));
    options.append(label);
  });
  card.append(top, markdown(q.text), options);
  const nav = el('div', 'mock-nav');
  const prev = button('← Previous', '', () => go('item', state.at - 1));
  prev.disabled = state.at === 0;
  nav.append(prev, last
    ? button('Review Exam →', 'primary', () => go('review'))
    : button('Next →', 'primary', () => go('item', state.at + 1)));
  return [bar, head, card, nav];
}

function renderReview() {
  const head = el('div', 'mock-head');
  head.append(el('strong', '', 'Review Items'), el('span', 'mock-timer', clock()));
  const grid = el('div', 'mock-grid');
  state.ids.forEach((id, n) => {
    const done = state.answers[id] != null;
    const tile = el('div', `mock-tile${state.flags[id] ? ' flagged' : ''}`);
    const top = el('div', 'mock-tile-top');
    top.append(button(`Item ${n + 1}`, 'mock-link', () => go('item', n)), flagSwitch(id, 'Review'));
    tile.append(top, el('span', done ? 'mock-done' : 'mock-open', done ? '● Completed' : '○ Incomplete'));
    grid.append(tile);
  });
  const nav = el('div', 'mock-nav spread');
  nav.append(button('← Previous', '', () => go('item', state.ids.length - 1)),
    button('Finish Exam →', 'primary', () => {
      const open = state.ids.filter((id) => state.answers[id] == null).length;
      const warn = open ? `${open} question${open > 1 ? 's are' : ' is'} unanswered. ` : '';
      if (confirm(`${warn}Finish the exam? You can't change your answers afterwards.`)) finish();
    }));
  return [head, grid, nav];
}

function renderResult() {
  const right = (id) => Boolean(texts.get(id).options[state.answers[id]]?.correct);
  const correct = state.ids.filter(right).length;
  const percent = Math.floor((100 * correct) / state.ids.length);
  const passed = percent >= ctx.config.passing;
  const minutes = Math.max(1, Math.round((state.finishedAt - (state.endsAt - ctx.config.minutes * 60000)) / 60000));
  if (!state.recorded) {
    state.recorded = true;
    save();
    addExam({ examKey: ctx.exam.key, exam: ctx.exam.label, topic: 'Exam', solved: correct, total: state.ids.length, minutes, passed });
  }
  const card = el('div', 'mock-card mock-result');
  card.append(el('h1', passed ? 'ok' : 'bad', `${percent}% · ${passed ? 'Passed' : 'Not passed'}`),
    el('p', 'mock-sub', `${correct} of ${state.ids.length} correct in ${minutes} min. ${ctx.config.passing}% is needed to pass.`));

  const domains = el('table');
  for (const c of ctx.exam.categories) {
    const ids = c.items.map((q) => q.id).filter((id) => state.ids.includes(id));
    if (!ids.length) continue;
    const tr = el('tr');
    tr.append(el('td', '', c.label), el('td', '', `${ids.filter(right).length} / ${ids.length}`));
    domains.append(tr);
  }
  card.append(el('h3', '', 'By domain'), domains, el('h3', '', 'Your answers'));

  state.ids.forEach((id, n) => {
    const q = texts.get(id);
    const d = el('details', right(id) ? 'ok' : 'bad');
    const summary = el('summary', '', `${right(id) ? '✓' : '✗'} ${n + 1}. ${q.text.trim()}`);
    d.append(summary);
    const list = el('ul');
    q.options.forEach((o, k) => {
      const li = el('li', o.correct ? 'ok' : state.answers[id] === k ? 'bad' : '');
      li.append(markdown(o.text, true));
      if (state.answers[id] === k) li.append(el('em', '', ' (your answer)'));
      list.append(li);
    });
    d.append(list);
    if (state.answers[id] == null) d.append(el('p', 'mock-sub', 'You did not answer this one.'));
    d.append(markdown(q.explanation));
    card.append(d);
  });

  const actions = el('div', 'mock-nav');
  actions.append(button('Take it again', 'primary', () => {
    state = null;
    save();
    render();
  }));
  card.append(actions);
  return [card];
}

function render() {
  const view = !state ? renderStart() : state.finishedAt ? renderResult()
    : state.view === 'review' ? renderReview() : renderItem();
  root.replaceChildren(...view);
  root.scrollTop = 0;
}
