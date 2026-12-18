Which statement about static Pods is true from a security view?

- [ ] They are validated by admission webhooks before they start, like all other Pods
- [ ] They can be stopped with kubectl delete, which removes the manifest from the node
- [ ] They always run unprivileged, since the kubelet drops their capabilities
- [x] Whoever can write to the kubelet's manifest directory can run Pods without API admission

---

The kubelet starts them directly, the mirror Pod is only a reflection.
