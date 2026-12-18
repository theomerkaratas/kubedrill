How is high availability commonly achieved for Prometheus alerting?

- [ ] It is not possible, since Prometheus runs as a single server with a local disk
- [ ] One server writes to the other's disk, so that its rules are evaluated twice
- [x] Two identical servers send alerts to one Alertmanager cluster, which deduplicates them
- [ ] Prometheus elects a leader with Raft, and only the leader evaluates the rules

---

Prometheus servers do not coordinate with each other.
