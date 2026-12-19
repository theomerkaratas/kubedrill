import { tooManyMessage } from './ratelimit.js';

const $ = (id) => document.getElementById(id);

const pages = {
  '/signin': {
    title: 'Sign in', sub: 'Welcome back to kubedrill.', submit: 'Sign in',
    switchText: 'No account yet?', switchLabel: 'Sign up', switchTo: '/signup',
  },
  '/signup': {
    title: 'Sign up', sub: 'Create an account to start practicing.', submit: 'Create account',
    switchText: 'Already have an account?', switchLabel: 'Sign in', switchTo: '/signin',
  },
};

function showForm(path, message = '') {
  const page = pages[path];
  const signup = path === '/signup';
  document.body.dataset.page = 'auth';
  document.title = `${page.title} · kubedrill`;
  $('auth-title').textContent = page.title;
  $('auth-sub').textContent = page.sub;
  $('auth-submit').textContent = page.submit;
  $('auth-switch-text').textContent = page.switchText;
  $('auth-switch-link').textContent = page.switchLabel;
  $('auth-switch-link').href = page.switchTo;

  const form = $('auth-form');
  const { password, confirm } = form.elements;
  password.autocomplete = signup ? 'new-password' : 'current-password';
  password.minLength = signup ? 8 : 0;
  $('auth-confirm').hidden = !signup;
  confirm.required = signup;

  const error = $('auth-error');
  const fail = (text) => {
    error.textContent = text;
    error.hidden = !text;
  };
  fail(message);

  form.onsubmit = async (e) => {
    e.preventDefault();
    fail('');
    if (signup && password.value !== confirm.value) return fail('The passwords do not match.');
    $('auth-submit').disabled = true;
    try {
      const res = await fetch(`/api/auth${path}`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ email: form.elements.email.value, password: password.value }),
      });
      if (res.ok) {
        let next = '/menu';
        try {
          next = sessionStorage.getItem('next') || next;
          sessionStorage.removeItem('next');
        } catch {}
        return location.replace(next);
      }
      if (res.status === 429) {
        fail(tooManyMessage(res.headers.get('Retry-After')));
        $('auth-submit').disabled = false;
        return;
      }
      const body = await res.json().catch(() => ({}));
      fail(body.error || `Something went wrong (HTTP ${res.status}).`);
    } catch {
      fail('Could not reach the server.');
    }
    $('auth-submit').disabled = false;
  };
}

// Resolves to the signed-in user. Otherwise shows the sign in or sign up page and resolves to null.
export async function requireUser() {
  const path = location.pathname.replace(/\/+$/, '') || '/';
  let res;
  try {
    res = await fetch('/api/auth/me', { cache: 'no-store' });
  } catch {
    res = null;
  }

  if (res?.ok) {
    if (path in pages) {
      location.replace('/menu');
      return null;
    }
    const user = await res.json();
    $('user-email').textContent = user.email;
    $('user-email').title = user.email;
    $('signout').onclick = async () => {
      await fetch('/api/auth/signout', { method: 'POST' });
      location.replace('/signin');
    };
    return user;
  }

  if (!(path in pages)) {
    try { if (path !== '/') sessionStorage.setItem('next', path); } catch {}
    history.replaceState(null, '', '/signin');
  }
  showForm(path in pages ? path : '/signin',
    res && res.status === 401 ? '' : 'The server is not reachable right now. Try again in a moment.');
  return null;
}
