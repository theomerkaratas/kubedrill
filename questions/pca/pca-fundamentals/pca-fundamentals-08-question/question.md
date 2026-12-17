In Kubernetes, how does Prometheus usually find Pods to scrape?

- [ ] With a static list that kubelet writes
- [x] With `kubernetes_sd_configs`, which watches the Kubernetes API
- [ ] By scanning the Pod CIDR
- [ ] Pods register themselves in Alertmanager

---

Service discovery keeps the target list in sync as Pods come and go.
