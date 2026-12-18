What is the job of kube-proxy?

- [ ] Pull container images
- [ ] Schedule Pods onto nodes
- [ ] Store Secrets
- [x] Maintain network rules on a node so that traffic to a Service reaches its Pods

---

kube-proxy programs iptables, IPVS or nftables rules for Services. It is not a proxy that traffic flows through in modern modes.
