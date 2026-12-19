// A small lab for the tests of questions.js: a handful of questions of several kinds, served from memory.
import DOMPurify from 'dompurify';
import { installDom, installFetch } from './fakedom.mjs';

// DOMPurify needs a real browser DOM; here markup is passed through as it is.
DOMPurify.sanitize = (html) => html;

const q = (exam, id, title, extra = {}) => ({ exam, id, title, description: `About ${id}`, ...extra });

export const index = [
  q('cka', 'helm-01-install', 'Helm: Install a chart', { difficulty: 'easy' }),
  q('cka', 'helm-02-upgrade', 'Helm: Upgrade a release', { difficulty: 'hard' }),
  q('cka', 'rbac-01-role', 'RBAC: Your first Role', { difficulty: 'medium' }),
  q('cka', 'cka-sim-a-01-kubeconfig', 'Exam Simulator #1: Read a kubeconfig'),
  q('cka', 'cka-sim-a-02-crash', 'Exam Simulator #1: A crashing API'),
  q('cka', 'cka-sim-b-01-sysctl', 'Exam Simulator #2: Kernel parameters'),
  q('sc104', 'sc104-templating-01-value', 'Chart Templating: Make the port configurable'),
  q('sc104', 'sc104-customize-01-question', 'Customize Charts: How many replicas?', { type: 'quiz' }),
  q('sc104', 'sc104-customize-02-question', 'Customize Charts: Which flag wins?', { type: 'quiz' }),
  q('pca', 'pca-concepts-01-question', 'Observability Concepts: Which signal follows a request?', { type: 'quiz' }),
  q('pca', 'pca-concepts-02-question', 'Observability Concepts: What is a counter?', { type: 'quiz' }),
  q('kcsa', 'kcsa-overview-01-question', 'Overview: What are the 4Cs?', { type: 'quiz' }),
];

const quizMd = (text, right, wrong) => `${text}\n\n- [ ] ${wrong}\n- [x] ${right}\n\n---\n\nBecause ${right}.`;

// Quiz questions of the CKA (they become the "mobile" quiz: topics, and a weekly schedule).
export const ckaQuiz = {
  topics: ['helm', 'rbac'].map((slug) => ({
    slug, label: slug === 'helm' ? 'Helm' : 'RBAC',
    questions: Array.from({ length: 3 }, (_, n) => ({
      text: `${slug} question ${n + 1}?`, options: ['no', 'yes', 'maybe'], answer: 1, why: `${slug} ${n + 1} is yes.`,
      ...(n === 0 ? { code: 'kubectl get pods' } : {}),
    })),
  })),
};

export const files = {
  '/questions/index.json': index,
  '/questions/cka/quiz.json': ckaQuiz,
  '/questions/manifest.json': { aliases: { 'helm-05-old-name': 'helm-02-upgrade', 'sc104-customize-09-old': 'sc104-customize-02-question' } },
  '/questions/sc104/sc104-customize/sc104-customize-01-question/question.md': quizMd('How many replicas?', 'Five', 'Three'),
  '/questions/sc104/sc104-customize/sc104-customize-02-question/question.md': quizMd('Which flag wins?', 'set', 'values'),
  '/questions/pca/pca-concepts/pca-concepts-01-question/question.md': quizMd('Which signal?', 'Traces', 'Logs'),
  '/questions/pca/pca-concepts/pca-concepts-02-question/question.md': quizMd('What is a counter?', 'Monotonic', 'Gauge'),
  '/questions/cka/scenarios/helm/helm-01-install/question.md': '# Install it',
  '/questions/cka/scenarios/helm/helm-01-install/intro.md': '# About Helm',
};

// Every question has a text, and every scenario an intro, where the app looks for them.
for (const { exam, id, type } of index) {
  const key = id.match(/^(.+?)-\d+-/)[1];
  const folder = exam === 'cka' ? `cka/${key.startsWith('cka-sim-') ? 'exams' : 'scenarios'}` : exam;
  const dir = `/questions/${folder}/${key}/${id}`;
  files[`${dir}/question.md`] ??= type === 'quiz' ? quizMd(`Question ${id}?`, 'Yes', 'No') : `# Task of ${id}`;
  if (type !== 'quiz' && !key.startsWith('cka-sim-')) files[`${dir}/intro.md`] ??= `# About ${id}`;
}

export async function bootLab({ url = '/menu', storage = {}, extra = {} } = {}) {
  const dom = installDom({ url, storage });
  const calls = installFetch({ ...files, ...extra });
  const { createProgress, useProgress } = await import('../../src/progress.js');
  // Progress in memory: the server is unreachable and no timer is left running.
  const progress = createProgress({ storage: localStorage, fetch: async () => { throw new TypeError('offline'); }, timers: { set: () => 0, clear: () => {} } });
  useProgress(progress);
  await progress.load({ id: 'u1' });
  const { initQuestions, setUser } = await import('../../src/questions.js');
  setUser({ id: 'u1' });
  await initQuestions();
  const visit = (path) => {
    dom.goto(path);
    dom.listeners.window.popstate.forEach((fn) => fn());
    return observe(dom);
  };
  return { dom, calls, visit, initial: observe(dom) };
}

const rows = (node) => node.querySelectorAll('.row').map((r) => ({
  text: r.children.map((c) => c.textContent).join('|'), href: r.href ?? null,
}));

// What the page shows after a route: everything a visitor can read or follow.
export function observe(dom) {
  return {
    path: dom.location.pathname,
    title: dom.doc.title,
    page: dom.body.dataset.page,
    kind: dom.body.dataset.kind,
    back: [dom.byId.back.href, dom.byId.back.textContent],
    crumbs: dom.byId.crumbs.children.map((c) => `${c.textContent}${c.href ? ` -> ${c.href}` : ''}`),
    heading: dom.byId.menu.querySelector('h1')?.textContent ?? null,
    rows: rows(dom.byId.menu),
  };
}
