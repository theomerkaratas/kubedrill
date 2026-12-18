What does `for: 10m` do in an alerting rule?

- [ ] The query looks back 10 minutes to find the last sample of each series
- [ ] The alert resolves by itself after 10 minutes, even if the expression is still true
- [x] The expression must stay true for 10 minutes before the alert fires
- [ ] The alert is repeated every 10 minutes by Prometheus while it is firing

---

Until then the alert is in the `pending` state.
