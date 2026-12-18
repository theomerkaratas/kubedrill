Which values does the scheduler use to decide whether a Pod fits on a node?

- [x] The resource requests of its containers
- [ ] The resource limits of its containers
- [ ] The current CPU usage of the node only
- [ ] The size of the container image

---

Limits are enforced at runtime by the kubelet and the container runtime. Requests are what the scheduler reserves.
