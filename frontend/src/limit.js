// A hands-on scenario is one timed session: 10 or 20 minutes from the moment its
// environment is ready. When the time is up the terminals are closed. Exam simulators
// have their own clock and are not affected.
import { onQuestionChange, onScenarioStart, restartScenario } from './questions.js';
import { onPrepared, onSolved, onClusterReset } from './environment.js';
import { endTerminals, ensureTerminal } from './terminals.js';

const CHOICES = [10, 20];
const $ = (id) => document.getElementById(id);

let question = null; // the open hands-on scenario
let deadline = null; // while the clock runs
let waiting = false; // started, but the environment isn't ready yet
let frozen = null; // what was left when the clock stopped

function minutes() {
  try {
    const saved = Number(localStorage.getItem('scenario-minutes'));
    if (CHOICES.includes(saved)) return saved;
  } catch {}
  return 20;
}

// Milliseconds to show in the top bar.
export function scenarioRemaining() {
  if (deadline !== null) return Math.max(0, deadline - Date.now());
  return frozen ?? minutes() * 60000;
}

function stop() {
  deadline = null;
  waiting = false;
  frozen = null;
  delete document.body.dataset.timeup;
}

function renderChoices() {
  $('intro-limit-choices').replaceChildren(...CHOICES.map((n) => {
    const b = document.createElement('button');
    b.type = 'button';
    b.textContent = `${n} minutes`;
    b.setAttribute('aria-pressed', String(n === minutes()));
    b.onclick = () => {
      try { localStorage.setItem('scenario-minutes', String(n)); } catch {}
      renderChoices();
    };
    return b;
  }));
}

function expire() {
  deadline = null;
  frozen = 0;
  endTerminals();
  document.body.dataset.timeup = '';
  $('workspace').inert = true;
  $('timeup-text').textContent = `The ${minutes()} minutes for this scenario are over and the terminal session was closed.`;
  $('timeup-back').href = question.category.path;
}

export function initLimit() {
  renderChoices();
  onQuestionChange((q) => {
    stop();
    question = q && q.type !== 'quiz' && !q.category.sim ? q : null;
  });
  onScenarioStart((q) => {
    if (q !== question) return;
    stop();
    waiting = true;
  });
  onPrepared((id) => {
    if (!waiting || id !== question?.id) return;
    waiting = false;
    deadline = Date.now() + minutes() * 60000;
  });
  onSolved((id) => {
    if (id !== question?.id || deadline === null) return;
    frozen = Math.max(0, deadline - Date.now());
    deadline = null;
  });
  onClusterReset(stop);
  $('timeup-retry').onclick = () => {
    ensureTerminal();
    restartScenario();
  };
  setInterval(() => {
    if (deadline !== null && Date.now() >= deadline) expire();
  }, 500);
}
