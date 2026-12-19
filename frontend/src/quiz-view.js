import { marked } from 'marked';
import DOMPurify from 'dompurify';
import { app, router } from './state.js';
import { el } from './dom.js';
import { markSolved } from './store.js';
import { noteAnswer } from './sessions.js';
import { savedAnswers, setAnswers } from './progress.js';

// Multiple choice. A topic is one view: Previous / Next move through its questions,
// and the chosen answers are kept until "Start over".
export const topicsPath = (c) => (c.day ? c.exam.mobilePath : c.mobile ? c.exam.mobileTopicsPath : c.listPath);
const quizIds = (c) => c.items.map((item) => item.id);
export const quizAnswers = (c) => savedAnswers(quizIds(c));
// `answers` is the whole new set of this topic's answers: one that is missing is removed.
const saveQuizAnswers = (c, answers) => setAnswers(quizIds(c), answers);

function goToQuestion(q) {
  // Replaced, not pushed: the browser's Back leaves the quiz instead of undoing each Next.
  history.replaceState(null, '', q.path);
  if (q === app.current) loadQuiz(q);
  else router.route();
}

function quizButton(text, className, onclick) {
  const b = el('button', className, text);
  b.type = 'button';
  b.onclick = onclick;
  return b;
}

// The question text, "- [ ]" / "- [x]" options, then "---" and the explanation.
export async function loadQuiz(q) {
  const box = document.getElementById('quiz');
  const mine = ++app.request;
  if (box.dataset.topic !== q.category.path) box.replaceChildren();
  box.dataset.topic = q.category.path;
  let md = q.md;
  if (md == null) try {
    const res = await fetch(q.file, { cache: 'no-store' });
    if (!res.ok) throw new Error(`HTTP ${res.status}`);
    md = await res.text();
  } catch (err) {
    if (mine === app.request) box.replaceChildren(el('p', 'quiz-error', `Could not load this question: ${err.message}`));
    return;
  }
  if (mine !== app.request) return;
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
      if (o.correct) markSolved(q.id, { minutes: Math.max(1, Math.round((Date.now() - app.openedAt) / 60000)), score: '1 / 1 correct' });
      noteAnswer(q.id);
      app.retrying.delete(q.id);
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
  if (saved && !app.retrying.has(q.id) && options.some((o) => o.text === saved.text)) reveal(saved);
  box.replaceChildren(card);
  box.scrollTop = 0;
  steps.querySelector('[aria-current]')?.scrollIntoView({ block: 'nearest' });
}

function showQuizResults(q) {
  app.request++;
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
