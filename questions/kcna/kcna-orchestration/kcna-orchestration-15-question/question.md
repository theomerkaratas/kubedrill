What does `securityContext.runAsNonRoot: true` do?

- [ ] Removes all Linux capabilities from every container in the Pod, at startup
- [ ] Makes the root file system of the container read-only, and nothing else
- [x] Makes the kubelet refuse to start a container that would run as UID 0
- [ ] Disables the service account token for the Pod and its containers

---

It is a good default for hardening workloads.
