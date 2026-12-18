What does `securityContext.runAsNonRoot: true` do?

- [ ] Removes all Linux capabilities
- [ ] Makes the root file system read-only
- [x] Makes the kubelet refuse to start a container that would run as UID 0
- [ ] Disables the service account token

---

It is a good default for hardening workloads.
