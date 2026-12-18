import { Terminal } from '@xterm/xterm';
import { FitAddon } from '@xterm/addon-fit';
import '@xterm/xterm/css/xterm.css';
import { onQuestionChange } from './questions.js';

// Protocol spoken with the env backend, on ws://<host>/ws/terminal
//   client -> server  binary frame: keystrokes (UTF-8)
//   client -> server  text frame:   {"type":"resize","cols":120,"rows":40}
//   server -> client  binary frame: terminal output (UTF-8)
const WS_URL = `${location.protocol === 'https:' ? 'wss' : 'ws'}://${location.host}/ws/terminal`;

const tabsEl = document.getElementById('tabs');
const areaEl = document.getElementById('terminals');
const sessions = [];
let active = null;
let counter = 0;
let ctrl = false;
const themes = {
  black: {
    background: '#000000', foreground: '#e5e5e5', cursor: '#e5e5e5', cursorAccent: '#000000',
    selectionBackground: '#3a3a3a',
  },
  white: {
    background: '#ffffff', foreground: '#111111', cursor: '#111111', cursorAccent: '#ffffff',
    selectionBackground: '#d9d9d9',
    black: '#000000', red: '#c4232d', green: '#1a7f37', yellow: '#7d4e00',
    blue: '#0969da', magenta: '#8250df', cyan: '#1b7c83', white: '#6e7781',
    brightBlack: '#57606a', brightRed: '#a40e26', brightGreen: '#116329', brightYellow: '#633c01',
    brightBlue: '#0550ae', brightMagenta: '#6639ba', brightCyan: '#156a70', brightWhite: '#57606a',
  },
};
const themeOptions = () => {
  const name = document.documentElement.dataset.theme === 'white' ? 'white' : 'black';
  // Programs often assume a dark background; keep their colors readable on white.
  return { theme: themes[name], minimumContrastRatio: name === 'white' ? 4.5 : 1 };
};
const mobile = window.matchMedia('(max-width: 800px), (max-height: 500px) and (pointer: coarse)');

function setCtrl(on) {
  ctrl = on;
  document.querySelector('[data-key="ctrl"]').setAttribute('aria-pressed', String(on));
}

function applyCtrl(data) {
  if (!ctrl || data.length !== 1) return data;
  setCtrl(false);
  const code = data.toUpperCase().charCodeAt(0);
  return code >= 64 && code <= 95 ? String.fromCharCode(code & 31) : data;
}

// Keys that phone keyboards don't have (or bury), shown under the terminal on small screens.
function initKeys() {
  const keys = document.getElementById('keys');
  // Don't take focus from the terminal, or the on-screen keyboard closes.
  keys.onpointerdown = keys.onmousedown = (e) => e.preventDefault();
  keys.onclick = (e) => {
    const button = e.target.closest('button');
    if (!button || !active) return;
    const { key, text } = button.dataset;
    if (key === 'ctrl') return setCtrl(!ctrl);
    const { term } = active;
    const arrow = (c) => `\x1b${term.modes.applicationCursorKeysMode ? 'O' : '['}${c}`;
    const seq = text ?? {
      esc: '\x1b', tab: '\t', 'ctrl-c': '\x03',
      up: arrow('A'), down: arrow('B'), right: arrow('C'), left: arrow('D'),
    }[key];
    term.input(seq);
  };
}

function createSession() {
  const el = document.createElement('div');
  el.className = 'term';
  areaEl.append(el);

  const term = new Terminal({
    cursorBlink: true,
    fontSize: mobile.matches ? 12 : 14,
    fontFamily: '"IBM Plex Mono", ui-monospace, "SF Mono", "Cascadia Code", Menlo, monospace',
    ...themeOptions(),
  });
  const fit = new FitAddon();
  term.loadAddon(fit);
  term.open(el);
  // The exam terminal has no mouse support: vi and less ask for it with these modes, and a click
  // must not move the cursor. Drop the requests, so that the mouse only selects text.
  const mouseModes = new Set([9, 1000, 1001, 1002, 1003, 1005, 1006, 1015, 1016]);
  term.parser.registerCsiHandler({ prefix: '?', final: 'h' }, (params) => params.every((p) => mouseModes.has(p)));

  const s = { name: `Terminal ${++counter}`, el, term, fit, ws: null, closed: false, connect };
  const encoder = new TextEncoder();
  const isOpen = () => s.ws?.readyState === WebSocket.OPEN;
  const sendSize = () => {
    if (isOpen()) s.ws.send(JSON.stringify({ type: 'resize', cols: term.cols, rows: term.rows }));
  };

  function connect() {
    term.writeln('\x1b[90mConnecting...\x1b[0m');
    s.ws = new WebSocket(WS_URL);
    s.ws.binaryType = 'arraybuffer';
    s.ws.onopen = () => { term.reset(); sendSize(); };
    s.ws.onmessage = (e) => term.write(typeof e.data === 'string' ? e.data : new Uint8Array(e.data));
    s.ws.onclose = (e) => {
      if (s.closed) return;
      s.ws = null;
      // 1013: the lab refuses more terminals. Say so, instead of blaming the environment.
      term.writeln(e.code === 1013
        ? '\x1b[33mToo many terminals are open. Close one, then retry here.\x1b[0m'
        : '\x1b[33mNot connected to a lab environment.\x1b[0m');
      term.writeln('\x1b[90mPress Enter to retry.\x1b[0m');
    };
  }

  term.onData((data) => {
    if (isOpen()) s.ws.send(encoder.encode(applyCtrl(data)));
    else if (!s.ws && data === '\r') connect();
  });
  term.onResize(sendSize);

  sessions.push(s);
  activate(s);
  connect();
}

function activate(s) {
  active = s;
  for (const x of sessions) x.el.hidden = x !== s;
  renderTabs();
  s.fit.fit();
  s.term.focus();
}

function closeSession(s) {
  s.closed = true;
  s.ws?.close();
  s.term.dispose();
  s.el.remove();
  const i = sessions.indexOf(s);
  sessions.splice(i, 1);
  if (!sessions.length) createSession();
  else activate(s === active ? sessions[Math.min(i, sessions.length - 1)] : active);
}

function renderTabs() {
  tabsEl.replaceChildren(...sessions.map((s) => {
    const tab = document.createElement('div');
    tab.className = s === active ? 'tab active' : 'tab';

    const label = document.createElement('button');
    label.textContent = s.name;
    label.onclick = () => activate(s);

    const close = document.createElement('button');
    close.className = 'close';
    close.textContent = '×';
    close.setAttribute('aria-label', `Close ${s.name}`);
    close.onclick = () => closeSession(s);

    tab.append(label, close);
    return tab;
  }));
}

function closeAllSessions() {
  for (const s of sessions.splice(0)) {
    s.closed = true;
    s.ws?.close();
    s.term.dispose();
    s.el.remove();
  }
  active = null;
  counter = 0;
  setCtrl(false);
  renderTabs();
}

export const endTerminals = closeAllSessions;
export function ensureTerminal() {
  if (!sessions.length) createSession();
}
// Closed and hidden until the environment module says it is ready.
export function lockTerminals() {
  closeAllSessions();
  document.getElementById('terminal-pane').dataset.locked = '';
}
export function unlockTerminals() {
  delete document.getElementById('terminal-pane').dataset.locked;
  ensureTerminal();
}

export function reconnectTerminals() {
  for (const s of sessions) if (!s.ws) s.connect();
}

export function initTerminals() {
  initKeys();
  new MutationObserver(() => {
    for (const s of sessions) Object.assign(s.term.options, themeOptions());
  }).observe(document.documentElement, { attributeFilter: ['data-theme'] });
  mobile.addEventListener('change', () => {
    for (const s of sessions) s.term.options.fontSize = mobile.matches ? 12 : 14;
    active?.fit.fit();
  });
  document.getElementById('tab-add').onclick = createSession;
  new ResizeObserver(() => active?.fit.fit()).observe(areaEl);
  // Terminals belong to one scenario: none on the menu, fresh ones for each question.
  // The questions of an exam simulator share theirs.
  onQuestionChange((question, sameExam) => {
    if (sameExam) return;
    lockTerminals();
  });
}
