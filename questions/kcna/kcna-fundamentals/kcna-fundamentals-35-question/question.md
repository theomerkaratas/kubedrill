What do you use to spread the replicas of an application across different nodes or zones?

- [ ] A ResourceQuota
- [x] Pod anti-affinity or topology spread constraints
- [ ] A LimitRange
- [ ] A ConfigMap

---

topologySpreadConstraints gives more control over how even the spread must be.
