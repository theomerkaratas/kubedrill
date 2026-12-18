Which Kubernetes feature protects the API server from being overwhelmed by one client?

- [ ] ResourceQuota, which limits how many objects a Namespace may create
- [ ] PodDisruptionBudget, which limits how many Pods may be evicted at a time
- [x] API Priority and Fairness
- [ ] NetworkPolicy, which limits which clients may open a connection to the API server

---

It sorts requests into priority levels and flows and queues them fairly. LimitRange and quotas apply to Namespaces, not to API requests.
