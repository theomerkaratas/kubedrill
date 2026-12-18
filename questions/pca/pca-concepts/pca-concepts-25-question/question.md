Why should latency of failed requests be tracked separately from latency of successful ones?

- [ ] Failed requests have no latency
- [ ] Prometheus cannot store both
- [ ] Successful requests are always slower
- [x] Fast errors can make the average latency look good while users are failing

---

This is advice from the four golden signals. A flood of quick 500 responses should not hide behind a good latency number.
