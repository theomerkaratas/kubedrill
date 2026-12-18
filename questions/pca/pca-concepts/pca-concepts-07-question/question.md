What is the main characteristic of a pull-based monitoring system?

- [ ] Targets send each metric to the server as soon as its value has changed
- [ ] Only logs are collected, and the server reads them from the disk of each target
- [ ] Metrics travel through a message queue to the server, which reads them in order
- [x] The monitoring server requests metrics from the targets

---

Prometheus scrapes an HTTP endpoint on each target on a schedule.
