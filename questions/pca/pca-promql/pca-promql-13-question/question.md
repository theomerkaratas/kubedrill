What is wrong with `rate(sum(http_requests_total)[5m])`?

- [ ] rate needs two arguments
- [ ] 5m is not a valid range
- [ ] sum cannot be used with counters
- [x] rate must be applied before sum, so counter resets of single series are handled

---

Write `sum(rate(http_requests_total[5m]))`.
