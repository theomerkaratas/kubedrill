Which Kubernetes feature protects the API server from being overwhelmed by one client?

- [ ] ResourceQuota
- [ ] PodDisruptionBudget
- [x] API Priority and Fairness
- [ ] NetworkPolicy

---

It sorts requests into priority levels and flows and queues them fairly. LimitRange and quotas apply to Namespaces, not to API requests.
