Which tool exposes CPU and memory usage per container on a Kubernetes node?

- [ ] CoreDNS, which exports the metrics of the DNS requests that Pods make
- [x] cAdvisor, built into the kubelet
- [ ] Alertmanager, which exports the CPU and memory use of the containers it notifies
- [ ] kube-state-metrics, which reports the resource use of each container on a node

---

kube-state-metrics reports object state, not resource usage.
