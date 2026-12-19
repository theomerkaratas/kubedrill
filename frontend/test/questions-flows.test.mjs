// Characterization of questions.js: the multiple-choice quiz, Review, exam simulators, finished rows,
// link handling and the helpers other modules import from it.
import test from 'node:test';
import assert from 'node:assert/strict';
import { FakeEl } from './helpers/fakedom.mjs';
import { bootLab } from './helpers/lab.mjs';

const lab = await bootLab();
const { dom, visit } = lab;
const q = await import('../src/questions.js');
const settle = () => new Promise((resolve) => setTimeout(resolve, 10));
const quizOf = () => dom.byId.quiz;
const options = () => quizOf().querySelectorAll('.quiz-option');
const button = (root, text) => root.querySelectorAll('button').find((b) => b.textContent === text);

test('a quiz question shows its text, options and steps, and wants an answer', async () => {
  visit('/cka/mobile/helm/1');
  await settle();
  const card = quizOf().children[0];
  assert.equal(card.className, 'quiz-card');
  assert.equal(card.querySelector('.quiz-kicker').textContent, 'CKA · Helm · Question 1 of 3');
  const text = card.querySelector('.quiz-text').innerHTML;
  assert.match(text, /helm question 1\?/);
  assert.match(text, /kubectl get pods/);
  assert.deepEqual(card.querySelectorAll('.quiz-steps button').map((b) => b.textContent), ['1', '2', '3']);
  assert.deepEqual(options().map((o) => o.children[0].textContent), ['A', 'B', 'C']);
  assert.equal(card.querySelector('.quiz-after').hidden, true);
  assert.equal(button(card, '← Previous').disabled, true);
  assert.ok(button(card, 'Next →'));
  assert.equal(q.currentQuestion().id, 'cka-mobile-helm-1');
});

test('a wrong answer is shown, can be retried, and waits in Review', async () => {
  options()[0].click();
  assert.deepEqual(options().map((o) => o.className), ['quiz-option wrong', 'quiz-option correct', 'quiz-option']);
  const after = quizOf().querySelector('.quiz-after');
  assert.equal(after.hidden, false);
  assert.equal(after.querySelector('strong').textContent, 'Not quite');
  assert.equal(quizOf().querySelector('.quiz-steps button').className, 'bad');
  const review = visit('/review');
  assert.equal(review.rows.find((r) => r.href === '/cka/mobile/helm/1').text, '|helm question 1?CKA · Helm · just now|Wrong');
  // Back on the question, the answer is still shown; "Try again" clears it.
  // A question opened from Review is shown unanswered, until it is answered again.
  dom.byId.menu.querySelectorAll('.row').find((r) => r.href === '/cka/mobile/helm/1').click();
  visit('/cka/mobile/helm/1');
  await settle();
  assert.equal(options()[0].classList.contains('wrong'), false, 'opened from Review: unanswered');
  options()[0].click();
  button(quizOf(), 'Try again').click();
  await settle();
  assert.deepEqual(options().map((o) => o.className), ['quiz-option', 'quiz-option', 'quiz-option']);
});

test('a right answer solves the question, in the topic and in the weekly schedule', async () => {
  options()[1].click();
  assert.deepEqual(options().map((o) => o.className), ['quiz-option', 'quiz-option correct', 'quiz-option']);
  assert.equal(quizOf().querySelector('.quiz-after strong').textContent, 'Correct');
  assert.equal(quizOf().querySelector('.quiz-steps button').className, 'ok');
  assert.deepEqual(visit('/cka/mobile/topics').rows[0], { text: '01|Helm|1 / 3', href: '/cka/mobile/helm' });
  const week = visit('/cka/mobile').rows.filter((r) => r.href.includes('/week-'));
  assert.equal(week.map((r) => Number(r.text.match(/(\d) \/ \d$/)[1])).reduce((a, b) => a + b, 0), 1);
  assert.equal(visit('/review').rows.length, 0, 'solved since: nothing to review');
  assert.match(dom.byId.menu.querySelector('.review-empty').querySelector('h2').textContent, /Nothing to review/);
});

test('Next moves through the topic without piling up history, and the results end it', async () => {
  visit('/cka/mobile/helm/1');
  await settle();
  const before = dom.log.length;
  button(quizOf(), 'Next →').click();
  await settle();
  assert.equal(dom.location.pathname, '/cka/mobile/helm/2');
  assert.deepEqual(dom.log.slice(before), [['replace', '/cka/mobile/helm/2']]);
  options()[0].click();
  button(quizOf(), 'Next →').click();
  await settle();
  assert.equal(quizOf().querySelector('.quiz-kicker').textContent, 'CKA · Helm · Question 3 of 3');
  button(quizOf(), 'See results').click();
  const card = quizOf().children[0];
  assert.equal(card.className, 'quiz-card quiz-results');
  assert.equal(card.querySelector('h1').textContent, '1 of 3 correct');
  assert.equal(card.querySelector('.quiz-summary').textContent, '1 wrong · 1 not answered');
  assert.equal(card.querySelector('a').textContent, 'Back to topics');
  assert.equal(card.querySelector('a').href, '/cka/mobile/topics');
  button(card, 'Start over').click();
  await settle();
  assert.equal(dom.location.pathname, '/cka/mobile/helm/1');
  assert.deepEqual(options().map((o) => o.className), ['quiz-option', 'quiz-option', 'quiz-option'], 'answers are gone');
});

test('opening a topic goes to where you left off', async () => {
  visit('/cka/mobile/rbac/1');
  await settle();
  options()[1].click();
  assert.equal(visit('/cka/mobile/rbac').path, '/cka/mobile/rbac/2');
  assert.equal(visit('/cka/mobile/week-1/monday').path.startsWith('/cka/mobile/week-1/monday/'), true);
});

test('a day of the schedule says so in its kicker and its way back', async () => {
  visit('/cka/mobile/week-1/monday/1');
  await settle();
  assert.match(quizOf().querySelector('.quiz-kicker').textContent, /^CKA · Week 1 · Monday · (Helm|RBAC) · Question 1 of 2$/);
  assert.deepEqual([dom.byId.back.href, dom.byId.back.textContent], ['/cka/mobile', '← Back']);
});

test('Review makes a session of the wrong ones, which is not kept after a reload', async () => {
  visit('/pca/questions/observability-concepts/1');
  await settle();
  options()[0].click(); // wrong: the right one is the second
  visit('/sc104/questions/customize-charts/2');
  await settle();
  options()[0].click();
  const review = visit('/review');
  assert.equal(review.heading, 'Review');
  assert.deepEqual(review.crumbs, ['Exams -> /menu', 'Review']);
  assert.equal(review.rows.length, 2);
  assert.equal(dom.byId.menu.querySelector('.menu-head p').textContent, '2 questions to try again, newest first.');
  const form = dom.byId.menu.querySelector('form');
  assert.equal(form.querySelector('input').value, '5');
  form.onsubmit({ preventDefault() {} });
  await settle();
  assert.equal(dom.location.pathname, '/review/session/1');
  assert.deepEqual(dom.byId.crumbs.children.map((c) => c.textContent), ['Exams', 'Review', 'Review session']);
  assert.match(quizOf().querySelector('.quiz-kicker').textContent, /^Review · Review session · (Observability Concepts|Customize Charts) · Question \d of 2$/);
  assert.equal(dom.byId.back.href, '/review');
  assert.equal(visit('/review/session/1').path, '/review/session/1');
});

test('a failed check of a hands-on question waits in Review, Partly passed when some was right', () => {
  q.recordFailure('helm-02-upgrade', { ok: 1, total: 3 });
  q.recordFailure('rbac-01-role', null);
  const rows = visit('/review').rows;
  assert.equal(rows.find((r) => r.href === '/cka/scenarios/helm/2').text, '|Upgrade a releaseCKA · Helm · just now|Partly passed 1 / 3');
  assert.equal(rows.find((r) => r.href === '/cka/scenarios/rbac/1').text, '|Your first RoleCKA · RBAC · just now|Not passed');
  // Quiz and hands-on are two kinds, and with both waiting you choose.
  const kind = dom.byId.menu.querySelector('form select');
  assert.deepEqual(kind.children.map((o) => o.textContent), ['Multiple choice (2)', 'Hands-on (2)']);
  assert.equal(visit('/menu').rows.at(-1).text, '|ReviewQuestions and tasks you got wrong, to try again|4 to review');
});

test('a solved scenario is a finished row that shows its numbers first', () => {
  q.markSolved('helm-01-install', { minutes: 7, score: '3 / 3' });
  const list = visit('/cka/scenarios/helm');
  assert.deepEqual(list.rows[0], { text: '✓|Install a charteasyAbout helm-01-install', href: '/cka/scenarios/helm/1' });
  assert.equal(dom.byId.menu.querySelectorAll('.row')[0].classList.contains('solved'), true);
  assert.equal(dom.byId.menu.querySelector('.menu-head p').textContent, '2 scenarios · 1 solved');
  const click = dom.byId.menu.querySelectorAll('.row')[0].click();
  assert.equal(click.defaultPrevented, true);
  const dialog = dom.body.children.at(-1);
  assert.equal(dialog.className, 'result-dialog');
  assert.deepEqual(dialog.children.slice(0, 3).map((c) => c.textContent), ['Install a chart', 'Completed in 7 min', 'Score: 3 / 3']);
  const [close, open] = dialog.querySelectorAll('button');
  assert.deepEqual([close.textContent, open.textContent], ['Close', 'Open']);
  open.click();
  assert.equal(dom.location.pathname, '/cka/scenarios/helm/1');
  // With a modifier key the link is left to the browser.
  const again = visit('/cka/scenarios/helm').rows;
  assert.equal(dom.byId.menu.querySelectorAll('.row')[0].click({ metaKey: true }).defaultPrevented, false);
  assert.equal(again.length, 2);
});

test('after a correct answer: the next question and the way out', () => {
  visit('/cka/scenarios/helm/1');
  const box = q.solvedActions();
  assert.deepEqual(box.children.map((a) => [a.textContent, a.href, a.className]),
    [['Next →', '/cka/scenarios/helm/2', 'action primary'], ['Exit to main menu', '/menu', 'action']]);
  visit('/cka/scenarios/helm/2');
  assert.deepEqual(q.solvedActions().children.map((a) => a.textContent), ['Exit to main menu']);
});

test('moving between the tasks of a simulator, flagging one to come back to', () => {
  const seen = [];
  q.onQuestionChange((question, same) => seen.push([question?.id ?? null, same]));
  visit('/cka/exam/1/1');
  assert.deepEqual(seen.at(-1), ['cka-sim-a-01-kubeconfig', false]);
  assert.equal(dom.byId['sim-title'].textContent, 'CKA Simulator #1');
  const select = dom.byId['sim-nav'].querySelector('select');
  assert.deepEqual(select.children.map((o) => [o.textContent, o.value, o.selected]),
    [['Question 1', '/cka/exam/1/1', true], ['Question 2', '/cka/exam/1/2', false]]);
  assert.equal(dom.byId.flag.textContent, '⚑ Flag this');
  dom.byId.flag.onclick();
  assert.equal(dom.byId.flag.textContent, '⚑ Flagged');
  assert.equal(dom.byId.flag.attributes['aria-pressed'], 'true');
  assert.equal(dom.data.get('solved:u1:flags'), '["cka-sim-a-01-kubeconfig"]');
  assert.equal(dom.byId['sim-nav'].querySelector('option').textContent, 'Question 1 ⚑');
  assert.deepEqual(dom.byId.flag.parentElement.querySelectorAll('.sim-step').map((s) => [s.tag, s.textContent]), [['span', '←'], ['a', 'Next →']]);
  select.value = '/cka/exam/1/2';
  select.onchange();
  assert.deepEqual(seen.at(-1), ['cka-sim-a-02-crash', true], 'the same simulator keeps its terminals');
  assert.equal(dom.location.pathname, '/cka/exam/1/2');
  dom.byId.flag.onclick();
  dom.byId.flag.onclick();
  assert.equal(dom.data.get('solved:u1:flags'), '["cka-sim-a-01-kubeconfig"]');
  visit('/menu');
  assert.deepEqual(seen.at(-1), [null, false]);
});

test('a scenario starts its task on Next, and again on restart', () => {
  const started = [];
  q.onScenarioStart((question) => started.push(question.id));
  visit('/cka/scenarios/helm/2');
  assert.equal(dom.body.dataset.stage, 'intro');
  dom.byId['intro-next'].onclick();
  assert.equal(dom.body.dataset.stage, 'task');
  assert.equal(dom.byId.workspace.inert, false);
  q.restartScenario();
  assert.deepEqual(started, ['helm-02-upgrade', 'helm-02-upgrade']);
});

test('what is kept for the lab cluster: prepared marks and running exams', () => {
  assert.equal(q.wasPrepared('helm-02-upgrade'), false);
  q.markPrepared('helm-02-upgrade');
  q.markPrepared('rbac-01-role');
  assert.equal(q.wasPrepared('helm-02-upgrade'), true);
  assert.equal(dom.data.get('solved:u1:prepared'), '["helm-02-upgrade","rbac-01-role"]');
  q.forgetPreparedOf([{ id: 'rbac-01-role' }]);
  assert.equal(dom.data.get('solved:u1:prepared'), '["helm-02-upgrade"]');
  assert.equal(q.userKey('difficulty'), 'solved:u1:difficulty');
  assert.equal(q.examNeedsCluster(), false);
  dom.data.set('solved:u1:exam:cka:1', JSON.stringify({ status: 'running' }));
  assert.equal(q.examNeedsCluster(), true);
  dom.data.set('solved:u1:exam:cka:1', JSON.stringify({ status: 'ended', results: [] }));
  assert.equal(q.examNeedsCluster(), false);
  dom.data.set('solved:u1:exam:cka:1', JSON.stringify({ status: 'ended' }));
  assert.equal(q.examNeedsCluster(), true, 'not scored yet');
  q.forgetPrepared();
  assert.equal(dom.data.has('solved:u1:prepared'), false);
  assert.equal(dom.data.has('solved:u1:exam:cka:1'), false, 'a new cluster ends exam attempts');
  q.markPrepared('a');
  q.forgetPreparedMarks();
  assert.equal(dom.data.has('solved:u1:prepared'), false);
});

test('links: .row, .crumbs a and .action are followed in the page; others are left alone', () => {
  const click = (init) => {
    const a = new FakeEl('a');
    Object.assign(a, { origin: 'http://lab', pathname: '/cka', ...init.props });
    a.classList.add(...(init.classes ?? ['row']));
    const e = { target: a, button: 0, defaultPrevented: false, preventDefault() { this.defaultPrevented = true; }, ...init.event };
    dom.listeners.document.click.forEach((fn) => fn(e));
    return e;
  };
  visit('/menu');
  const pushed = dom.log.length;
  assert.equal(click({}).defaultPrevented, true);
  assert.equal(dom.location.pathname, '/cka');
  assert.equal(dom.log.length, pushed + 1);
  assert.equal(click({ props: { origin: 'http://elsewhere' } }).defaultPrevented, false);
  assert.equal(click({ classes: ['plain'] }).defaultPrevented, false);
  assert.equal(click({ event: { ctrlKey: true } }).defaultPrevented, false);
  // Leaving a hands-on scenario asks first, a quiz does not.
  visit('/cka/scenarios/helm/2');
  let asked = 0;
  globalThis.confirm = () => { asked++; return false; };
  const back = click({ classes: ['back'], props: { pathname: '/cka/scenarios/helm' } });
  assert.equal(back.defaultPrevented, true);
  assert.equal(asked, 1);
  assert.equal(dom.location.pathname, '/cka/scenarios/helm/2', 'stays when declined');
  globalThis.confirm = () => true;
  click({ classes: ['back'], props: { pathname: '/cka/scenarios/helm' } });
  assert.equal(dom.location.pathname, '/cka/scenarios/helm');
});
