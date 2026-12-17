Which expression gives the per-second request rate over the last 5 minutes?

- [x] `rate(http_requests_total[5m])`
- [ ] `delta(http_requests_total)`
- [ ] `http_requests_total / 5m`
- [ ] `rate(http_requests_total)`

---

`rate` needs a range vector and returns the average per-second increase of a counter.
