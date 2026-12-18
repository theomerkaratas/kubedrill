How can a workload be kept on dedicated nodes away from untrusted workloads?

- [ ] Use a headless Service, so that the Pods are only reached by their own addresses
- [x] Taint the nodes and combine tolerations with node affinity
- [ ] Add a readiness probe, so that untrusted Pods never become ready on those nodes
- [ ] Set a higher replica count, so that the trusted Pods fill up the dedicated nodes

---

Taints keep others off; affinity keeps the workload on those nodes.
