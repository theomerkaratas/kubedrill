// k6 workload for the checker:  BASE=http://localhost:8000 ID=pods-01-ok k6 run bench/checker.js
// Each request starts bash, sources lib.sh and check.sh, and parses its output: process start-up
// dominates, so this measures the service's overhead around a check, not a check against a cluster.
import http from 'k6/http';
import { check } from 'k6';

export const options = {
  scenarios: { load: { executor: 'constant-vus', vus: Number(__ENV.VUS || 16), duration: __ENV.DURATION || '20s' } },
  summaryTrendStats: ['avg', 'med', 'p(90)', 'p(95)', 'p(99)', 'max'],
};

export default function () {
  const res = http.post(`${__ENV.BASE || 'http://localhost:8000'}/api/check/${__ENV.ID || 'pods-01-ok'}`);
  check(res, { 'passed': (r) => r.status === 200 && r.json('passed') === true });
}
