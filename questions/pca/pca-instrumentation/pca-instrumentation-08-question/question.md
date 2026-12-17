How do you check from outside whether an HTTPS endpoint answers with status 200?

- [ ] Use kube-state-metrics
- [ ] Install node_exporter on your laptop
- [ ] Add a recording rule
- [x] Probe it with blackbox_exporter

---

blackbox_exporter performs HTTP, TCP, DNS and ICMP probes on behalf of Prometheus.
