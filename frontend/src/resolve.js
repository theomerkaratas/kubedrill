import { mocks } from './mock.js';
import { app } from './state.js';
import { exams } from './catalog.js';
import { solved } from './store.js';
import { quizAnswers } from './quiz-view.js';

// The page an address leads to. Old links are carried to the URLs of today, an address that leads
// nowhere to the menu (the address bar is corrected), and a topic that is one screen to its question.
export function resolve() {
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
