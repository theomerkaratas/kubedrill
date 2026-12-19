import { mocks } from './mock.js';
import { weekdays } from './schedule.js';
import { describeAttempt, lastAttempt, resultOf, sessions } from './sessions.js';
import { listName, exams } from './catalog.js';
import { el, menu, renderMenu, row, withResult } from './dom.js';
import { solved, userKey } from './store.js';
import { needsFullLab } from './lab.js';
import { reviewEntries } from './review-view.js';

// The lists a visitor picks from: the tracks, an exam's ways in, topics, and the scenarios of a topic.

function itemResult(q) {
  const r = resultOf(q.id);
  return r ? [`Completed in ${r.minutes} min`, `Score: ${r.score}`] : ['Completed. No time or score was recorded for this one.'];
}

function progress(items) {
  const done = solved();
  return items.filter((q) => done.has(q.id)).length;
}

const noun = (items) => (items.every((q) => q.type === 'quiz') ? 'questions' : 'scenarios');

export function renderHome() {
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
export function renderExam(exam) {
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

export function renderMobile(exam) {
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

export function renderMobileTopics(exam) {
  renderMenu(`${exam.label} Quiz topics`, exam.name, [{ grid: true, rows: exam.mobile.map(categoryRow) }]);
}

export function renderScenarios(exam, quiz = exam.choice) {
  renderMenu(`${exam.label} ${quiz ? 'Questions' : 'Scenarios'}`, exam.name,
    [{ grid: true, rows: exam.categories.filter((c) => !c.sim && c.quiz === quiz).map(categoryRow) }]);
}

export function renderSims(exam) {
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

export function renderCategory(c) {
  const done = solved();
  const rows = c.items.map((q, i) => {
    const node = row({ href: q.path, tile: done.has(q.id) ? '✓' : String(i + 1).padStart(2, '0'),
      title: q.name, description: q.description, solvedMark: done.has(q.id), difficulty: q.difficulty, needsFullLab: needsFullLab(q) });
    return done.has(q.id) ? withResult(node, q.name, itemResult(q)) : node;
  });
  renderMenu(c.label, `${c.items.length} ${noun(c.items)} · ${progress(c.items)} solved`, [{ grid: 2, rows }]);
  // Only lists of scenarios with levels get the filter.
  if (c.items.some((q) => q.difficulty)) menu.querySelector('.menu-head').append(levelFilter(c.items, rows));
}
