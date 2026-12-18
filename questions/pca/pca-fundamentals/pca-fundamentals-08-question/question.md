In Kubernetes, how does Prometheus usually find Pods to scrape?

- [ ] With a static list that the kubelet writes into a file on each node
- [x] With `kubernetes_sd_configs`, which watches the Kubernetes API
- [ ] By scanning the Pod CIDR of the cluster for addresses that answer on a port
- [ ] The Pods register themselves in Alertmanager, which hands the list to Prometheus

---

Service discovery keeps the target list in sync as Pods come and go.
