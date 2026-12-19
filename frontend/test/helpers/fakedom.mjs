// A very small DOM, just enough to run questions.js (routing and rendering) under node --test.
// Install it with installDom() BEFORE importing src modules; they look the page up at import time.
const IDS = ['task-content', 'menu', 'crumbs', 'back', 'workspace', 'intro-body', 'intro-kicker', 'intro-title',
  'intro-next', 'sim-title', 'sim-nav', 'flag', 'quiz', 'mock', 'history', 'history-list', 'history-empty'];

export class FakeEl {
  constructor(tag = 'div') {
    this.tagName = tag.toUpperCase();
    this.children = [];
    this.parentElement = null;
    this.dataset = {};
    this.attributes = {};
    this.listeners = {};
    this.className = '';
    this.hidden = false;
    this.inert = false;
    this.style = {};
    this._text = '';
    this._html = '';
    this.scrollTop = 0;
    const cls = () => new Set(this.className.split(/\s+/).filter(Boolean));
    this.classList = {
      add: (...c) => { const s = cls(); c.forEach((x) => s.add(x)); this.className = [...s].join(' '); },
      remove: (...c) => { const s = cls(); c.forEach((x) => s.delete(x)); this.className = [...s].join(' '); },
      contains: (c) => cls().has(c),
    };
  }
  get tag() { return this.tagName.toLowerCase(); }
  get textContent() { return this._text + this.children.map((c) => c.textContent).join(''); }
  set textContent(v) { this.children = []; this._text = String(v); }
  get innerHTML() { return this._html; }
  set innerHTML(v) { this.children = []; this._text = ''; this._html = String(v); }
  get firstChild() { return this.children[0] ?? null; }
  get outerHTML() { return `<${this.tag}></${this.tag}>`; }
  _adopt(c) { if (typeof c === 'string') { const t = new FakeEl('#text'); t._text = c; c = t; } c.parentElement = this; return c; }
  append(...cs) { this.children.push(...cs.map((c) => this._adopt(c))); }
  prepend(...cs) { this.children.unshift(...cs.map((c) => this._adopt(c))); }
  replaceChildren(...cs) { this.children = []; this._text = ''; this.append(...cs); }
  remove() { if (this.parentElement) this.parentElement.children = this.parentElement.children.filter((c) => c !== this); }
  setAttribute(k, v) { this.attributes[k] = String(v); if (k === 'href') this.href = String(v); }
  getAttribute(k) { return k === 'href' ? (this.href ?? null) : (this.attributes[k] ?? null); }
  addEventListener(type, fn) { (this.listeners[type] ??= []).push(fn); }
  click(init = {}) {
    const e = { target: this, button: 0, defaultPrevented: false, preventDefault() { this.defaultPrevented = true; }, ...init };
    for (const fn of this.listeners.click ?? []) fn(e);
    this.onclick?.(e);
    return e;
  }
  showModal() {}
  close() {}
  scrollIntoView() {}
  _selfMatches(sel) {
    return sel.split(',').some((part) => {
      const s = part.trim();
      const m = s.match(/^([a-z0-9]*)((?:\.[\w-]+)*)((?:\[[\w-]+\])*)$/i);
      if (!m) return false;
      const [, tag, classes, attrs] = m;
      if (tag && this.tag !== tag.toLowerCase()) return false;
      if (classes && !classes.slice(1).split('.').every((c) => this.classList.contains(c))) return false;
      if (attrs && ![...attrs.matchAll(/\[([\w-]+)\]/g)].every(([, a]) => a in this.attributes)) return false;
      return true;
    });
  }
  matches(sel) { return this._selfMatches(sel); }
  closest(sel) { for (let n = this; n; n = n.parentElement) if (n._selfMatches?.(sel)) return n; return null; }
  // Selector lists and descendant combinators ("nav button"); no other combinators.
  _matchesPath(parts, root) {
    if (!this._selfMatches(parts.at(-1))) return false;
    let at = this.parentElement;
    for (let i = parts.length - 2; i >= 0; i--) {
      while (at && at !== root.parentElement && !at._selfMatches?.(parts[i])) at = at.parentElement;
      if (!at || at === root.parentElement) return false;
      at = at.parentElement;
    }
    return true;
  }
  querySelectorAll(sel) {
    const alternatives = sel.split(',').map((part) => part.trim().split(/\s+/));
    const out = [];
    const walk = (n) => n.children.forEach((c) => { if (alternatives.some((parts) => c._matchesPath(parts, this))) out.push(c); walk(c); });
    walk(this);
    return out;
  }
  querySelector(sel) { return this.querySelectorAll(sel)[0] ?? null; }
}

// A page's clocks (the timed exam, a retry) must not keep the test process alive.
function unrefTimers() {
  for (const name of ['setTimeout', 'setInterval']) {
    const real = globalThis[name];
    if (real.unrefed) continue;
    globalThis[name] = Object.assign((...args) => { const t = real(...args); t?.unref?.(); return t; }, { unrefed: true });
  }
}

export function installDom({ url = '/menu', storage = {} } = {}) {
  unrefTimers();
  const byId = Object.fromEntries(IDS.map((id) => [id, new FakeEl(id === 'quiz' || id === 'mock' ? 'div' : 'div')]));
  byId.flag.parentElement = new FakeEl('div');
  byId.flag.parentElement.children.push(byId.flag);
  const body = new FakeEl('body');
  const logo = new FakeEl('svg');
  const listeners = { document: {}, window: {} };
  const doc = {
    body,
    title: '',
    visibilityState: 'visible',
    getElementById: (id) => byId[id] ?? null,
    createElement: (tag) => new FakeEl(tag),
    querySelector: (sel) => (sel === '.logo' ? logo : null),
    addEventListener: (type, fn) => { (listeners.document[type] ??= []).push(fn); },
  };
  const data = new Map(Object.entries(storage));
  const local = {
    getItem: (k) => (data.has(k) ? data.get(k) : null),
    setItem: (k, v) => { data.set(k, String(v)); },
    removeItem: (k) => { data.delete(k); },
    key: (i) => [...data.keys()][i] ?? null,
    get length() { return data.size; },
  };
  // Object.keys(localStorage) must list the stored keys, like a browser's.
  const store = new Proxy(local, {
    ownKeys: () => [...data.keys()],
    getOwnPropertyDescriptor: (t, k) => (data.has(k) ? { enumerable: true, configurable: true, value: data.get(k) } : undefined),
  });
  const location = { pathname: '', hash: '', origin: 'http://lab' };
  const set = (u) => { const [p, h = ''] = u.split('#'); location.pathname = p; location.hash = h ? `#${h}` : ''; };
  set(url);
  const log = [];
  const history = {
    pushState: (_s, _t, u) => { log.push(['push', u]); set(u); },
    replaceState: (_s, _t, u) => { log.push(['replace', u]); set(u); },
  };
  Object.assign(globalThis, {
    document: doc, location, history, localStorage: store,
    addEventListener: (type, fn) => { (listeners.window[type] ??= []).push(fn); },
    confirm: () => true,
  });
  return { byId, body, doc, location, history, log, data, listeners, goto: set };
}

// Serve JSON and text for fetch from a map: path -> value (string or object).
export function installFetch(files) {
  const calls = [];
  globalThis.fetch = async (url) => {
    calls.push(String(url));
    const hit = files[String(url)];
    if (hit === undefined) return { ok: false, status: 404, json: async () => ({}), text: async () => '' };
    return { ok: true, status: 200, json: async () => hit, text: async () => (typeof hit === 'string' ? hit : JSON.stringify(hit)) };
  };
  return calls;
}
