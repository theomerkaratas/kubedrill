What do you use to spread the replicas of an application across different nodes or zones?

- [ ] A ResourceQuota for each node and zone of the cluster
- [x] Pod anti-affinity or topology spread constraints
- [ ] A LimitRange per zone, with a maximum for each node
- [ ] A ConfigMap that lists the nodes and zones to use

---

topologySpreadConstraints gives more control over how even the spread must be.
