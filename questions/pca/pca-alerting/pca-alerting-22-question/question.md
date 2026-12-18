How do Alertmanager instances in a high-availability cluster share notification and silence state?

- [ ] Through etcd
- [ ] Through a shared database
- [x] With a gossip protocol
- [ ] Through the Pushgateway

---

Each Prometheus sends alerts to every instance, and the cluster avoids duplicate notifications.
