// Characterization of questions.js: what each URL resolves to and what its page shows. These pin the
// behaviour while the file is split into modules; they must pass before and after.
import test from 'node:test';
import assert from 'node:assert/strict';
import { bootLab } from './helpers/lab.mjs';

const lab = await bootLab();
const { dom, visit } = lab;
const pick = (o, ...keys) => Object.fromEntries(keys.map((k) => [k, o[k]]));

test('the home page lists the tracks, with progress, and Review', () => {
  const home = lab.initial;
  assert.deepEqual(pick(home, 'path', 'title', 'page', 'heading', 'crumbs'),
    { path: '/menu', title: 'kubedrill', page: 'home', heading: 'Choose a track', crumbs: [] });
  const byText = (needle) => home.rows.find((r) => r.text.startsWith(needle));
  assert.deepEqual(byText('CKA|'), { text: 'CKA|Certified Kubernetes Administrator|0 / 6 scenarios', href: '/cka' });
  assert.deepEqual(byText('KCSA|'), { text: 'KCSA|Kubernetes and Cloud Native Security Associate|0 / 1 questions', href: '/kcsa' });
  assert.deepEqual(byText('SC104|'), { text: 'SC104|Developing Helm Charts|0 / 3 scenarios', href: '/sc104' });
  assert.deepEqual(byText('CKAD|'), { text: 'CKAD|Certified Kubernetes Application Developer|Coming soon', href: null });
  assert.equal(home.rows.length, 12);
  assert.deepEqual(home.rows.at(-1), { text: '|ReviewQuestions and tasks you got wrong, to try again|All clear', href: '/review' });
});

test('an exam offers scenarios, an exam and a quiz', () => {
  const o = visit('/cka');
  assert.equal(o.title, 'CKA · kubedrill');
  assert.equal(o.page, 'exam');
  assert.deepEqual(o.back, ['/menu', '← Back']);
  assert.deepEqual(o.crumbs, ['Exams -> /menu', 'CKA']);
  assert.deepEqual(o.rows, [
    { text: '|Scenarios3 scenarios in 2 topics|0 / 3', href: '/cka/scenarios' },
    { text: '|Exam2 exam simulators · 2 hours each|0 / 3', href: '/cka/exam' },
    { text: '|Quiz6 quick questions in 2 topics, no terminal needed|0 / 6', href: '/cka/mobile' },
  ]);
});

test('an exam with hands-on and multiple-choice questions lists both', () => {
  assert.deepEqual(visit('/sc104').rows, [
    { text: '|Scenarios1 scenarios in 1 topics|0 / 1', href: '/sc104/scenarios' },
    { text: '|ExamNo exam simulator yet|Coming soon', href: null },
    { text: '|Questions2 questions in 1 topics|0 / 2', href: '/sc104/questions' },
  ]);
  const list = visit('/sc104/questions');
  assert.equal(list.heading, 'SC104 Questions');
  assert.deepEqual(list.rows, [{ text: '01|Customize Charts|0 / 2', href: '/sc104/questions/customize-charts' }]);
});

test('an exam of multiple-choice questions has /questions where the others have /scenarios', () => {
  assert.deepEqual(visit('/pca').rows, [
    { text: '|Questions2 questions in 1 topics|0 / 2', href: '/pca/questions' },
    { text: '|ExamNo exam simulator yet|Coming soon', href: null },
  ]);
  const list = visit('/pca/questions');
  assert.deepEqual(pick(list, 'heading', 'crumbs', 'back'),
    { heading: 'PCA Questions', crumbs: ['Exams -> /menu', 'PCA -> /pca', 'Questions'], back: ['/pca', '← Back'] });
  assert.deepEqual(list.rows, [{ text: '01|Observability Concepts|0 / 2', href: '/pca/questions/observability-concepts' }]);
  // The old URL, from before /questions existed.
  assert.equal(visit('/pca/scenarios').path, '/pca/questions');
  assert.equal(visit('/pca/scenarios/observability-concepts').path, '/pca/questions/observability-concepts/1');
});

test('topics and the list of scenarios of a topic', () => {
  const topics = visit('/cka/scenarios');
  assert.equal(topics.heading, 'CKA Scenarios');
  assert.deepEqual(topics.crumbs, ['Exams -> /menu', 'CKA -> /cka', 'Scenarios']);
  assert.deepEqual(topics.rows, [
    { text: '01|Helm|0 / 2', href: '/cka/scenarios/helm' },
    { text: '02|RBAC|0 / 1', href: '/cka/scenarios/rbac' },
  ]);
  const helm = visit('/cka/scenarios/helm');
  assert.deepEqual(pick(helm, 'title', 'page', 'heading', 'back'),
    { title: 'Helm · kubedrill', page: 'category', heading: 'Helm', back: ['/cka/scenarios', '← Back'] });
  assert.deepEqual(helm.crumbs, ['Exams -> /menu', 'CKA -> /cka', 'Scenarios -> /cka/scenarios', 'Helm']);
  assert.deepEqual(helm.rows, [
    { text: '01|Install a charteasyAbout helm-01-install', href: '/cka/scenarios/helm/1' },
    { text: '02|Upgrade a releasehardAbout helm-02-upgrade', href: '/cka/scenarios/helm/2' },
  ]);
});

test('a list of scenarios with levels has a filter that is kept per account', () => {
  visit('/cka/scenarios/helm');
  const bar = dom.byId.menu.querySelector('.levels');
  const buttons = bar.querySelectorAll('.level');
  assert.deepEqual(buttons.map((b) => b.textContent), ['All 2', 'Easy 1', 'Hard 1']);
  assert.deepEqual(buttons.map((b) => b.attributes['aria-pressed']), ['true', 'false', 'false']);
  buttons[2].click();
  assert.equal(dom.data.get('solved:u1:difficulty'), 'hard');
  const hidden = dom.byId.menu.querySelectorAll('.row').map((r) => r.hidden);
  assert.deepEqual(hidden, [true, false]);
  // The choice comes back with the page.
  visit('/cka/scenarios/helm');
  assert.deepEqual(dom.byId.menu.querySelectorAll('.level').map((b) => b.attributes['aria-pressed']), ['false', 'false', 'true']);
  dom.byId.menu.querySelectorAll('.level')[0].click();
});

test('a scenario opens at its own URL, with crumbs and a way out', () => {
  const o = visit('/cka/scenarios/helm/2');
  assert.deepEqual(pick(o, 'path', 'title', 'page', 'kind'),
    { path: '/cka/scenarios/helm/2', title: 'Upgrade a release · kubedrill', page: 'scenario', kind: 'lab' });
  assert.deepEqual(o.back, ['/cka/scenarios/helm', '← Exit']);
  assert.deepEqual(o.crumbs, ['CKA -> /cka', 'Scenarios -> /cka/scenarios', 'Helm -> /cka/scenarios/helm', 'Upgrade a release']);
  assert.equal(dom.body.dataset.stage, 'intro', 'a scenario opens on its intro');
  assert.equal(dom.byId.workspace.inert, true);
  assert.equal(dom.byId['intro-title'].textContent, 'Upgrade a release');
  assert.equal(dom.byId['intro-kicker'].textContent, 'CKA · Helm · Scenario 2 of 2');
});

test('old links keep working', () => {
  // from before the exam was part of the URL
  assert.equal(visit('/helm/1').path, '/cka/scenarios/helm/1');
  // from before /scenarios
  assert.equal(visit('/cka/helm/2').path, '/cka/scenarios/helm/2');
  // a renamed question (questions/manifest.json aliases): its old number in the old topic
  assert.equal(visit('/cka/scenarios/helm/5').path, '/cka/scenarios/helm/2');
  assert.equal(visit('/sc104/questions/customize-charts/9').path, '/sc104/questions/customize-charts/2');
  // trailing slashes and fragments
  assert.equal(visit('/cka/scenarios/helm/').path, '/cka/scenarios/helm');
});

test('an unknown address leads to the menu', () => {
  assert.equal(visit('/nope').path, '/menu');
  assert.equal(visit('/cka/scenarios/helm/99').path, '/menu');
  assert.equal(visit('/ckad').path, '/menu', 'an exam with no questions yet');
  assert.equal(visit('/review/session/1').path, '/review', 'a review session is not kept');
});

test('exam simulators open on their first task', () => {
  const list = visit('/cka/exam');
  assert.equal(list.heading, 'CKA Exams');
  assert.deepEqual(list.rows, [
    { text: '01|Exam Simulator #12 tasks · 2 hours|0 / 2', href: '/cka/exam/1/1' },
    { text: '02|Exam Simulator #21 tasks · 2 hours|0 / 1', href: '/cka/exam/2/1' },
  ]);
  const o = visit('/cka/exam/1');
  assert.deepEqual(pick(o, 'path', 'title', 'page', 'kind', 'back'),
    { path: '/cka/exam/1/1', title: 'Read a kubeconfig · kubedrill', page: 'scenario', kind: 'sim', back: ['/cka/exam', '← Exit'] });
  assert.deepEqual(o.crumbs, ['CKA -> /cka', 'Exam -> /cka/exam', 'Exam Simulator #1']);
  assert.equal(dom.body.dataset.stage, 'task', 'a simulator has no intro');
  assert.equal(visit('/cka/exam/1/2').title, 'A crashing API · kubedrill');
});

test('the quiz is a weekly schedule and a list of topics', () => {
  const week = visit('/cka/mobile');
  assert.equal(week.heading, 'CKA Quiz');
  assert.deepEqual(week.crumbs, ['Exams -> /menu', 'CKA -> /cka', 'Quiz']);
  assert.deepEqual(week.rows.slice(0, 3).map((r) => r.href),
    ['/cka/mobile/week-1/monday', '/cka/mobile/week-1/tuesday', '/cka/mobile/week-1/wednesday']);
  assert.deepEqual(week.rows.at(-1), { text: '|By topicAll 2 topics', href: '/cka/mobile/topics' });
  const topics = visit('/cka/mobile/topics');
  assert.deepEqual(topics.rows, [
    { text: '01|Helm|0 / 3', href: '/cka/mobile/helm' },
    { text: '02|RBAC|0 / 3', href: '/cka/mobile/rbac' },
  ]);
  assert.deepEqual(topics.crumbs, ['Exams -> /menu', 'CKA -> /cka', 'Quiz -> /cka/mobile', 'Topics']);
});

test('a quiz topic or day opens on its first question', () => {
  const t = visit('/cka/mobile/helm');
  assert.deepEqual(pick(t, 'path', 'title', 'kind', 'back'),
    { path: '/cka/mobile/helm/1', title: 'Helm · kubedrill', kind: 'quiz', back: ['/cka/mobile/topics', '← Back'] });
  assert.deepEqual(t.crumbs, ['CKA -> /cka', 'Quiz -> /cka/mobile/topics', 'Helm']);
  const d = visit('/cka/mobile/week-1/monday/2');
  assert.deepEqual(pick(d, 'path', 'title', 'back'),
    { path: '/cka/mobile/week-1/monday/2', title: 'Week 1 · Monday · kubedrill', back: ['/cka/mobile', '← Back'] });
});

test('a single multiple-choice exam goes straight to its questions', () => {
  // KCSA has a timed exam: /kcsa/exam is its first (only) one, and there is nothing to list.
  assert.equal(visit('/kcsa/exam').path, '/kcsa/exam/1');
  const o = visit('/kcsa/exam/1');
  // The tab keeps its plain title here: the name of a timed exam never reaches it.
  assert.deepEqual(pick(o, 'page', 'title', 'back'), { page: 'mock', title: 'kubedrill', back: ['/kcsa', '← Exit'] });
  assert.deepEqual(o.crumbs, ['Exams -> /menu', 'KCSA -> /kcsa', 'Exam']);
});
