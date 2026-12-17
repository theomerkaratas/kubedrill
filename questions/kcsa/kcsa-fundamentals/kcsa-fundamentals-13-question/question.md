How can a workload be kept on dedicated nodes away from untrusted workloads?

- [ ] Use a headless Service
- [x] Taint the nodes and combine tolerations with node affinity
- [ ] Add a readiness probe
- [ ] Set a higher replica count

---

Taints keep others off; affinity keeps the workload on those nodes.
