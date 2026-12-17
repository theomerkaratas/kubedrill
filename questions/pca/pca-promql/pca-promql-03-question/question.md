Which query shows the total request rate per `status` label, across all instances?

- [ ] `count by (status) (http_requests_total)`
- [ ] `rate(sum by (status) (http_requests_total)[5m])`
- [ ] `sum(http_requests_total) group status`
- [x] `sum by (status) (rate(http_requests_total[5m]))`

---

Take the rate first, then aggregate, so that counter resets are handled per series.
