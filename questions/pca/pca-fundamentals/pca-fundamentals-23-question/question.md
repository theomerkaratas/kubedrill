Which endpoint tells you whether Prometheus is ready to serve queries?

- [ ] /status
- [x] /-/ready
- [ ] /api/v1/up
- [ ] /metrics/ready

---

/-/healthy tells whether the process is up, /-/ready whether it is ready to serve traffic.
