What is wrong with `rate(sum(http_requests_total)[5m])`?

- [ ] rate needs two arguments, the range vector and the offset of the evaluation
- [ ] 5m is not a valid range for rate, which needs at least a value of 15m
- [ ] sum cannot be used with counters, since the result is no longer monotonic
- [x] rate must be applied before sum, so counter resets of single series are handled

---

Write `sum(rate(http_requests_total[5m]))`.
