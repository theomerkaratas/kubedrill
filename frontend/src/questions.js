import { marked } from 'marked';
import DOMPurify from 'dompurify';
import { mocks, openMock, closeMock } from './mock.js';
import { exams, groupByCategory, listName, loadAliases, loadMobile, topicArea } from './catalog.js';
import { renderCategory, renderExam, renderHome, renderMobile, renderMobileTopics, renderScenarios, renderSims } from './menus.js';
import { app, listeners, router, startListeners } from './state.js';
import { content, el, setCrumbs, showMessage } from './dom.js';
import { accountKey, flagged, markSolved, solved, toggleFlag } from './store.js';

// What other modules import from here lives in state.js and store.js.
export { onQuestionChange, onScenarioStart } from './state.js';
export { examNeedsCluster, forgetPrepared, forgetPreparedMarks, forgetPreparedOf, markPrepared, markSolved, recordFailure, setUser, userKey, wasPrepared } from './store.js';
import { noteAnswer, visitTopic } from './sessions.js';
import { savedAnswers, setAnswers } from './progress.js';
import { REVIEW, renderReview } from './review-view.js';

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

export const currentQuestion = () => app.current;

function startTask() {
  setStage('task');
  startListeners.forEach((fn) => fn(app.current));
}

// Runs the open scenario again from its task: a new setup and a new clock.
export function restartScenario() {
  if (app.current) startTask();
}

async function loadText(q) {
  const mine = ++app.request;
  content.replaceChildren();
  try {
    const res = await fetch(q.file, { cache: 'no-store' });
    if (!res.ok) throw new Error(`HTTP ${res.status}`);
    const md = await res.text();
    if (mine !== app.request) return;
    content.innerHTML = DOMPurify.sanitize(marked.parse(md));
    content.scrollTop = 0;
  } catch (err) {
    if (mine === app.request) showMessage('Could not load this question', `${q.file}: ${err.message}`);
  }
}

// Every scenario opens on an intro of what it covers; "Next" reveals the task.
function setStage(stage) {
  document.body.dataset.stage = stage;
  document.getElementById('workspace').inert = stage === 'intro';
}

async function loadIntro(q) {
  const mine = app.request;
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
    if (mine === app.request) body.innerHTML = DOMPurify.sanitize(marked.parse(md));
  } catch {
    // A scenario without an intro opens on its task.
    if (mine === app.request) startTask();
  }
}

// Shown under a correct answer.
export function solvedActions() {
  const box = el('div', 'result-actions');
  const items = app.current.category.items;
  const next = items[items.indexOf(app.current) + 1];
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
  // A renamed question's old link, unless the old path is somebody's now.
  if (app.renamed.has(path) && !app.questions.some((q) => q.path === path)) path = app.renamed.get(path);
  const within = (p, base) => p === base || p.startsWith(`${base}/`);
  // Links from before the exam was part of the URL: /helm/4
  if (app.categories.some((c) => c.exam.key === 'cka' && within(`/cka${path}`, c.legacy))) {
    path = `/cka${path}`;
  }
  // Multiple-choice exams used to list their questions under /scenarios.
  const old = exams.find((e) => e.choice && within(path, `/${e.key}/scenarios`));
  if (old) path = `${old.scenariosPath}${path.slice(`/${old.key}/scenarios`.length)}`;
  // Links from before /scenarios and /exam: /cka/helm/4
  const moved = app.categories.find((c) => within(path, c.legacy));
  if (moved) path = moved.path + path.slice(moved.legacy.length);
  // A certification with a single multiple-choice exam has nothing to list.
  const single = exams.find((e) => mocks[e.key] && e.examPath === path);
  if (single) path = `${path}/1`;
  let category = app.categories.find((c) => c.path === path) ?? null;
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
  if (path.startsWith('/review/') && !app.questions.some((q) => q.path === path)) path = '/review';
  const question = app.questions.find((q) => q.path === path) ?? null;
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
  if (a.matches('.back') && app.current && !app.current.category.quiz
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
    openMock(mock, accountKey());
  } else {
    setCrumbs();
    renderHome();
  }
  const name = (question && c.quiz ? c.label : question?.name) ?? category?.label ?? exam?.label
    ?? (review && 'Review') ?? (mobile && `${mobile.label} Quiz`) ?? (mobileTopics && `${mobileTopics.label} Quiz topics`) ?? (scenarios && `${scenarios.label} ${listName(scenarios)}`) ?? (questionsList && `${questionsList.label} Questions`) ?? (sims && `${sims.label} Exams`) ?? (mock && `${mock.label} Exam`);
  document.title = name ? `${name} · kubedrill` : 'kubedrill';

  if (question === app.current) return;
  // Moving between the questions of one simulator stays on the same screen, with the same terminals.
  const sameExam = Boolean(question && c.sim && app.current?.category === c);
  app.current = question;
  app.openedAt = Date.now();
  app.request++;
  listeners.forEach((fn) => fn(app.current, sameExam));
  if (app.current) {
    if (app.current.type === 'quiz') return loadQuiz(app.current);
    loadText(app.current);
    if (c.sim) {
      renderSimNav(app.current);
      app.request++;
      startTask();
      loadText(app.current);
    } else {
      loadIntro(app.current);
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
  if (app.current?.category.sim) renderSimNav(app.current);
}

export function openQuestion(q) {
  if (location.pathname !== q.path) history.pushState(null, '', q.path);
  route();
}
router.route = route;
router.open = openQuestion;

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
  if (q === app.current) loadQuiz(q);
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

function fail(title, text) {
  document.body.dataset.page = 'scenario';
  setStage('task');
  showMessage(title, text);
}

export async function initQuestions() {
  try {
    const res = await fetch('/questions/index.json', { cache: 'no-store' });
    if (!res.ok) throw new Error(`HTTP ${res.status}`);
    app.questions = await res.json();
  } catch (err) {
    fail('Could not load the question list', err.message);
    return;
  }
  if (!app.questions.length) {
    fail('No questions yet', 'Practice questions will appear here.');
    return;
  }
  app.categories = groupByCategory(app.questions);
  await loadMobile();
  await loadAliases();
  addEventListener('popstate', route);
  document.addEventListener('click', navigate);
  route();
}
