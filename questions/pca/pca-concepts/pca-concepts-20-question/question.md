What is context propagation in tracing?

- [ ] Reloading alert rules
- [ ] Replicating the TSDB
- [ ] Copying dashboards between teams
- [x] Passing trace and span IDs along with requests between services

---

Without it each service would start a new, unconnected trace. W3C Trace Context defines the headers.
