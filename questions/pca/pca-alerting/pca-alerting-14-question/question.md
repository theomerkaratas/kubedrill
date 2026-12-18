What does `continue: true` on a route do?

- [ ] The alert never resolves, and it stays active until a person silences it
- [ ] Alertmanager skips grouping, and sends each alert on its own to the receiver
- [x] The alert is also matched against the following sibling routes
- [ ] Prometheus keeps scraping a target that is down, until the alert is resolved

---

By default matching stops at the first matching route.
