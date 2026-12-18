Why are averages a poor way to describe request latency?

- [ ] They always exceed the maximum, because slow requests count more than fast ones
- [ ] Prometheus cannot store them, since it only keeps counters and gauges as samples
- [x] They hide the slow tail that some users experience
- [ ] They cannot be computed from a histogram, only from the raw requests of a log

---

Look at percentiles such as p95 or p99.
