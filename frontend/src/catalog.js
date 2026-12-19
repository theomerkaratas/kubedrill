import { weekSchedule } from './schedule.js';
import { app } from './state.js';
import { setAliases } from './progress.js';
import { cleanAliases, renamedPaths } from './aliases.js';

// The questions, grouped: the exams, their topics, and where each question lives.
// (index.json is read in questions.js; this turns it into exams, topics and URLs.)

export const exams = [
  { key: 'cka', label: 'CKA', name: 'Certified Kubernetes Administrator' },
  { key: 'ckad', label: 'CKAD', name: 'Certified Kubernetes Application Developer' },
  { key: 'cks', label: 'CKS', name: 'Certified Kubernetes Security Specialist' },
  { key: 'kcna', label: 'KCNA', name: 'Kubernetes and Cloud Native Associate' },
  { key: 'kcsa', label: 'KCSA', name: 'Kubernetes and Cloud Native Security Associate' },
  { key: 'pca', label: 'PCA', name: 'Prometheus Certified Associate' },
  { key: 'sc104', label: 'SC104', name: 'Developing Helm Charts' },
  { key: 'cnpa', label: 'CNPA', name: 'Certified Cloud Native Platform Engineering Associate' },
  { key: 'tf004', label: 'TF004', name: 'HashiCorp Certified: Terraform Associate (004)' },
  { key: 'lfcs', label: 'LFCS', name: 'Linux Foundation Certified System Administrator' },
  { key: 'lfca', label: 'LFCA', name: 'Linux Foundation Certified IT Associate' },
].map((exam) => ({ ...exam, path: `/${exam.key}`, scenariosPath: `/${exam.key}/scenarios`, questionsPath: `/${exam.key}/questions`, choice: false, examPath: `/${exam.key}/exam`, mobilePath: `/${exam.key}/mobile`, mobileTopicsPath: `/${exam.key}/mobile/topics`, categories: [], mobile: [], days: [] }));


// An exam whose questions are all multiple choice (KCNA, KCSA, PCA, CNPA) has questions, not
// scenarios, so its list lives at /<exam>/questions. /<exam>/scenarios still works.
export const listName = (exam) => (exam.choice ? 'Questions' : 'Scenarios');
// What a topic is called in the list of sessions.
export const topicArea = (c) => (c.mobile ? 'Quiz' : c.quiz ? 'Questions' : 'Scenarios');

export function groupByCategory(all) {
  const groups = new Map();
  for (const exam of exams) {
    const own = all.filter((q) => q.exam === exam.key);
    exam.choice = own.length > 0 && own.every((q) => q.type === 'quiz');
    exam.scenariosPath = `/${exam.key}/${exam.choice ? 'questions' : 'scenarios'}`;
  }
  for (const q of all) {
    const exam = exams.find((e) => e.key === q.exam);
    const [, key, number] = q.id.match(/^(.+?)-(\d+)-/);
    // An exam with hands-on scenarios and multiple-choice questions (SC104) keeps both in one
    // topic folder: they are two groups, the questions listed at /<exam>/questions.
    const gkey = `${exam.key}/${key}${q.type === 'quiz' ? '/questions' : ''}`;
    if (!groups.has(gkey)) {
      const prefix = q.title.match(/^([^:]+): /);
      const label = prefix ? prefix[1] : key;
      const slug = label.toLowerCase().replace(/[^a-z0-9]+/g, '-');
      const sim = /^cka-sim-/.test(key);
      const path = sim
        ? `${exam.examPath}/${exam.categories.filter((c) => c.sim).length + 1}`
        : `${q.type === 'quiz' ? exam.questionsPath : exam.scenariosPath}/${slug}`;
      // The URL from before /scenarios, /questions and /exam existed. Old links and saved quiz answers use it.
      const quiz = q.type === 'quiz';
      const legacy = quiz && !exam.choice ? path : `${exam.path}/${slug}`;
      const group = { label, key, path, legacy, exam, items: [], sim, quiz,
        listName: quiz ? 'Questions' : 'Scenarios', listPath: quiz ? exam.questionsPath : exam.scenariosPath };
      groups.set(gkey, group);
      exam.categories.push(group);
    }
    const group = groups.get(gkey);
    q.category = group;
    const folder = q.exam === 'cka' ? `cka/${group.sim ? 'exams' : 'scenarios'}` : q.exam;
    q.file = `/questions/${folder}/${key}/${q.id}/question.md`;
    q.path = `${group.path}/${parseInt(number, 10)}`;
    q.name = q.title.startsWith(`${group.label}: `) ? q.title.slice(group.label.length + 2) : q.title;
    group.items.push(q);
  }
  return [...groups.values()];
}

// Certifications with quiz questions, in /questions/<exam>/quiz.json. Shown on every device.
const mobileExams = ['cka', 'ckad', 'sc104', 'pca', 'kcsa', 'kcna'];

function mobileMarkdown(item) {
  const code = item.code ? `\n\n\`\`\`bash\n${item.code}\n\`\`\`` : '';
  const options = item.options.map((text, n) => `- [${n === item.answer ? 'x' : ' '}] ${text}`);
  return `${item.text}${code}\n\n${options.join('\n')}\n\n---\n\n${item.why}`;
}

// They become ordinary multiple-choice topics, kept apart from the certification's
// scenarios. Loaded on every device, so the quiz shows on laptops as well as phones.
export async function loadMobile() {
  await Promise.all(exams.filter((e) => mobileExams.includes(e.key)).map(async (exam) => {
    let data;
    try {
      const res = await fetch(`/questions/${exam.key}/quiz.json`, { cache: 'no-store' });
      if (!res.ok) return;
      data = await res.json();
    } catch { return; }
    for (const topic of data.topics) {
      const path = `${exam.mobilePath}/${topic.slug}`;
      const group = { label: topic.label, path, legacy: path, exam, items: [], sim: false, quiz: true, mobile: true };
      topic.questions.forEach((item, n) => group.items.push({
        id: `${exam.key}-mobile-${topic.slug}-${n + 1}`, exam: exam.key, type: 'quiz', category: group,
        path: `${path}/${n + 1}`, name: item.text, md: mobileMarkdown(item),
      }));
      exam.mobile.push(group);
      app.categories.push(group);
      app.questions.push(...group.items);
    }
    // The same questions again, dealt out over the weekdays. A question keeps its id,
    // so answering it counts in both places.
    for (const { week, day, items } of weekSchedule(exam.mobile)) {
      const path = `${exam.mobilePath}/week-${week}/${day.toLowerCase()}`;
      const group = { label: `Week ${week} · ${day}`, path, legacy: path, exam, sim: false, quiz: true, mobile: true, week, day };
      group.items = items.map((q, n) => ({ ...q, category: group, topic: q.category.label, path: `${path}/${n + 1}` }));
      exam.days.push(group);
      app.categories.push(group);
      app.questions.push(...group.items);
    }
  }));
}

// questions/manifest.json says which questions were renamed. Without it (an older pack, or the
// request failing) nothing is renamed.
export async function loadAliases() {
  try {
    const res = await fetch('/questions/manifest.json', { cache: 'no-store' });
    if (!res.ok) return;
    const aliases = cleanAliases((await res.json()).aliases);
    setAliases(aliases);
    app.renamed = renamedPaths(aliases, app.categories, (id) => app.questions.find((q) => q.id === id));
  } catch {}
}
