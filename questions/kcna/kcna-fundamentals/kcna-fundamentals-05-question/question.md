What is the job of kube-proxy?

- [ ] Pulls the container images from the registry on behalf of the kubelet
- [ ] Schedules the Pods onto nodes, based on the resources that are free
- [ ] Stores the Secrets of the cluster in an encrypted form on each node
- [x] Maintains network rules so that traffic to a Service reaches its Pods

---

kube-proxy programs iptables, IPVS or nftables rules for Services. It is not a proxy that traffic flows through in modern modes.
