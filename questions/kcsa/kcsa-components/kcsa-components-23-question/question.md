Which statement about static Pods is true from a security view?

- [ ] They are validated by admission webhooks before they start
- [ ] They can be stopped with kubectl delete
- [ ] They always run unprivileged
- [x] Whoever can write to the kubelet's manifest directory can run Pods without going through API admission

---

The kubelet starts them directly, the mirror Pod is only a reflection.
