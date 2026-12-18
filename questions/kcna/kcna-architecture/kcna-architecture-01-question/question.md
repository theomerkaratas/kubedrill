How does Prometheus collect metrics by default?

- [ ] Targets push every single event to it over SMTP, in real time, as mails
- [ ] It reads the metrics out of the log files on the nodes of the cluster
- [ ] It samples the system calls of every process that runs on the node
- [x] It scrapes the HTTP endpoints of its targets regularly (pull model)

---

The Pushgateway exists for short-lived jobs. Data is queried with PromQL.
