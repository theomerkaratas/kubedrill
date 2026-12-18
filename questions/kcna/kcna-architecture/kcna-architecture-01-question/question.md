How does Prometheus collect metrics by default?

- [ ] Targets push every event to it over SMTP
- [ ] It reads logs from files
- [ ] It samples system calls
- [x] It scrapes HTTP endpoints of its targets at regular intervals (pull model)

---

The Pushgateway exists for short-lived jobs. Data is queried with PromQL.
