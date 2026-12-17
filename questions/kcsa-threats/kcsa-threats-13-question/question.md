Which combination most easily leads to a container escape?

- [ ] An emptyDir volume and two replicas
- [ ] A memory limit and a readiness probe
- [x] `hostPID: true` together with `privileged: true`
- [ ] A read-only root filesystem and a non-root user

---

With both, a process can enter the namespaces of host processes.
