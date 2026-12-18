What is context propagation in tracing?

- [ ] Reloading the alert rules of a Prometheus server after the files were changed
- [ ] Replicating the TSDB of a server to another one, so that both have the same data
- [ ] Copying dashboards between teams, so that each of them can use the same panels
- [x] Passing trace and span IDs along with requests between services

---

Without it each service would start a new, unconnected trace. W3C Trace Context defines the headers.
