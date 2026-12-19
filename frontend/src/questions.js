import { openMock, closeMock } from './mock.js';
import { resolve } from './resolve.js';
import { groupByCategory, listName, loadAliases, loadMobile, topicArea } from './catalog.js';
import { renderCategory, renderExam, renderHome, renderMobile, renderMobileTopics, renderScenarios, renderSims } from './menus.js';
import { app, listeners, router } from './state.js';
import { setCrumbs, showMessage } from './dom.js';
import { loadIntro, loadText, refreshSimNav, renderSimNav, restartScenario, setStage, solvedActions, startTask } from './scenario-view.js';
import { accountKey } from './store.js';

// What other modules import from here lives in state.js and store.js.
export { onQuestionChange, onScenarioStart } from './state.js';
export { refreshSimNav, restartScenario, solvedActions } from './scenario-view.js';
export { examNeedsCluster, forgetPrepared, forgetPreparedMarks, forgetPreparedOf, markPrepared, markSolved, recordFailure, setUser, userKey, wasPrepared } from './store.js';
import { visitTopic } from './sessions.js';
import { loadQuiz, topicsPath } from './quiz-view.js';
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

export function openQuestion(q) {
  if (location.pathname !== q.path) history.pushState(null, '', q.path);
  route();
}
router.route = route;
router.open = openQuestion;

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
