import './style.css';
import './task.css';
import './panels.css';
import { requireUser } from './auth.js';
import { initQuestions, onQuestionChange, setUser } from './questions.js';
import { initTerminals } from './terminals.js';
import { initEnvironment } from './environment.js';
import { initExam, examRemaining } from './exam.js';
import { initLimit, scenarioRemaining } from './limit.js';
import { copyText } from './clipboard.js';
import { initSessions } from './sessions.js';
import { initDisk } from './disk.js';
import { initProgress } from './progress.js';

const $ = (id) => document.getElementById(id);

function initSplitter() {
  const splitter = $('splitter');
  const workspace = $('workspace');
  let pct = 40;
  const set = (value) => {
    pct = Math.min(75, Math.max(20, value));
    workspace.style.setProperty('--split', `${pct}%`);
  };
  splitter.onpointerdown = (e) => {
    splitter.setPointerCapture(e.pointerId);
    splitter.classList.add('dragging');
  };
  splitter.onpointermove = (e) => {
    if (!splitter.hasPointerCapture(e.pointerId)) return;
    const { left, width } = workspace.getBoundingClientRect();
    set(((e.clientX - left) / width) * 100);
  };
  splitter.onlostpointercapture = () => splitter.classList.remove('dragging');
  splitter.onkeydown = (e) => {
    if (e.key === 'ArrowLeft') set(pct - 2);
    if (e.key === 'ArrowRight') set(pct + 2);
  };
}

// The clock in the top bar: a countdown for the open scenario or exam simulator.
function initTimer() {
  let sim = false;
  const render = () => {
    const total = Math.ceil((sim ? examRemaining() : scenarioRemaining()) / 1000);
    $('timer-value').textContent = [total / 3600, (total / 60) % 60, total % 60]
      .map((n) => String(Math.floor(n)).padStart(2, '0')).join(':');
  };
  onQuestionChange((q) => {
    sim = Boolean(q?.category.sim);
    render();
  });
  setInterval(render, 500);
}

function initTheme() {
  const root = document.documentElement;
  const set = (theme) => {
    root.dataset.theme = theme;
    document.querySelector('meta[name="theme-color"]').content = theme === 'white' ? '#ffffff' : '#000000';
    try { localStorage.setItem('theme', theme); } catch {}
  };
  $('theme-toggle').onclick = () => set(root.dataset.theme === 'white' ? 'black' : 'white');
  set(root.dataset.theme);
}

function initMobile() {
  const workspace = $('workspace');
  const buttons = [...document.querySelectorAll('#view-switch button[data-view]')];
  const show = (view) => {
    workspace.dataset.view = view;
    for (const b of buttons) b.setAttribute('aria-pressed', String(b.dataset.view === view));
  };
  for (const button of buttons) {
    button.onclick = () => {
      show(button.dataset.view);
      document.activeElement?.blur();
    };
  }
  onQuestionChange(() => show('task'));
  // iOS doesn't shrink the page when the on-screen keyboard opens; follow the visible height.
  const vv = window.visualViewport;
  if (!vv) return;
  const fitViewport = () => {
    if (Math.abs(vv.scale - 1) > 0.01) return;
    document.documentElement.style.setProperty('--app-height', `${vv.height}px`);
    window.scrollTo(0, 0);
  };
  vv.addEventListener('resize', fitViewport);
  fitViewport();
}

function initCopy() {
  let hide;
  // A small label just above the pointer.
  const toast = (text, e) => {
    const el = $('toast');
    el.textContent = text;
    el.style.left = `${Math.min(innerWidth - 70, Math.max(70, e.clientX))}px`;
    el.style.top = `${Math.max(32, e.clientY - 12)}px`;
    el.classList.add('show');
    clearTimeout(hide);
    hide = setTimeout(() => el.classList.remove('show'), 1500);
  };
  $('task-content').addEventListener('click', async (e) => {
    const code = e.target.closest('code') ?? e.target.closest('pre')?.querySelector(':scope > code');
    if (!code) return;
    try {
      await copyText(code.textContent.replace(/\n$/, ''));
      toast('Copy', e);
    } catch {
      toast('Could not copy', e);
    }
  });
}

initTheme();
// Set when the image is built, from the VERSION file.
if (import.meta.env.VITE_APP_VERSION) document.getElementById('brand-version').textContent = `v${import.meta.env.VITE_APP_VERSION}`;
requireUser().then(async (user) => {
  if (!user) return;
  setUser(user);
  // Solved marks, results, sessions and quiz answers come from the server; this waits a few seconds
  // at most and otherwise starts from what this browser has.
  await initProgress(user);
  initSplitter();
  initTimer();
  initCopy();
  initMobile();
  initTerminals();
  initEnvironment();
  initExam();
  initLimit();
  // The Sessions list opens right under its button.
  for (const [button, list] of [['sessions-button', 'history']]) {
    document.getElementById(list).addEventListener('beforetoggle', (e) => {
      if (e.newState !== 'open') return;
      const r = document.getElementById(button).getBoundingClientRect();
      const box = e.target;
      box.style.top = `${Math.round(r.bottom + 6)}px`;
      box.style.left = `${Math.max(14, Math.min(Math.round(r.left), innerWidth - Math.min(560, innerWidth - 28) - 14))}px`;
    });
  }
  initSessions();
  initDisk();
  // Last: it routes to the current URL, which notifies the modules above.
  initQuestions();
});
