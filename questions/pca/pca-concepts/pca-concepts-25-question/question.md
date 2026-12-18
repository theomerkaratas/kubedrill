Why should latency of failed requests be tracked separately from latency of successful ones?

- [ ] Failed requests have no latency, since the connection is closed at once
- [ ] Prometheus cannot store both in one histogram, as the buckets would overlap
- [ ] Successful requests are always slower, so that they would hide the errors
- [x] Fast errors can make the average latency look good while users are failing

---

This is advice from the four golden signals. A flood of quick 500 responses should not hide behind a good latency number.
