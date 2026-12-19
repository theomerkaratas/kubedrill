// k6 workload for the auth service:  BASE=http://localhost:8000 MODE=verify|signin k6 run bench/auth.js
// verify: what nginx asks for on every request of a signed-in page (a database lookup).
// signin: scrypt-bound (16 MiB and ~5 passes per hash), so it measures CPU more than the runtime.
import http from 'k6/http';
import { check } from 'k6';

const MODE = __ENV.MODE || 'verify';
const BASE = __ENV.BASE || 'http://localhost:8000';
const VUS = Number(__ENV.VUS || (MODE === 'verify' ? 32 : 8));
const JSON_HEADERS = { headers: { 'Content-Type': 'application/json' } };

export const options = {
  scenarios: { load: { executor: 'constant-vus', vus: VUS, duration: __ENV.DURATION || '20s' } },
  summaryTrendStats: ['avg', 'med', 'p(90)', 'p(95)', 'p(99)', 'max'],
};

export function setup() {
  const email = `bench-${Date.now()}@example.com`;
  const res = http.post(`${BASE}/api/auth/signup`, JSON.stringify({ email, password: 'benchmark-password' }), JSON_HEADERS);
  if (res.status !== 201) throw new Error(`signup: ${res.status} ${res.body}`);
  return { email, cookie: res.cookies.kubedrill_session[0].value };
}

export default function (data) {
  if (MODE === 'verify') {
    const res = http.get(`${BASE}/api/auth/verify`, { cookies: { kubedrill_session: data.cookie } });
    check(res, { 'verify is 204': (r) => r.status === 204 });
  } else {
    const res = http.post(`${BASE}/api/auth/signin`, JSON.stringify({ email: data.email, password: 'benchmark-password' }), JSON_HEADERS);
    check(res, { 'signin is 200': (r) => r.status === 200 });
  }
}
