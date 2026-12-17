How is high availability commonly achieved for Prometheus alerting?

- [ ] It is not possible
- [ ] One server writes to the other's disk
- [x] Two identical Prometheus servers send alerts to the same Alertmanager cluster, which deduplicates them
- [ ] Prometheus elects a leader with Raft

---

Prometheus servers do not coordinate with each other.
