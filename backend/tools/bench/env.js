// k6 workload for the env service's cheap endpoints:  BASE=http://localhost:8000 k6 run bench/env.js
// The status page is polled by every open tab; a lease is renewed by every tab each minute.
import http from 'k6/http';
import { check } from 'k6';

export const options = {
  scenarios: { load: { executor: 'constant-vus', vus: Number(__ENV.VUS || 32), duration: __ENV.DURATION || '20s' } },
  summaryTrendStats: ['avg', 'med', 'p(90)', 'p(95)', 'p(99)', 'max'],
};

export default function () {
  const base = __ENV.BASE || 'http://localhost:8000';
  check(http.get(`${base}/api/env/status`), { 'status is 200': (r) => r.status === 200 });
  check(http.post(`${base}/api/env/lease/tab-${__VU}`), { 'lease is 200': (r) => r.status === 200 });
}
