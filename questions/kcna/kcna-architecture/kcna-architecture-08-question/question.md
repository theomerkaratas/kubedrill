What does the Horizontal Pod Autoscaler do?

- [x] Changes the number of Pod replicas based on metrics such as CPU use
- [ ] Changes the CPU limit of a container that is running, when the load grows
- [ ] Adds more nodes to the cluster when there are Pods that stay pending
- [ ] Moves Pods between the nodes to balance the load of the cluster

---

It needs a metrics source such as metrics-server. The Cluster Autoscaler adds nodes, and the Vertical Pod Autoscaler adjusts requests.
