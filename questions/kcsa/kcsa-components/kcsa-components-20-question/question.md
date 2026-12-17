Where is `--profiling=false` recommended for control plane components, and why?

- [ ] On etcd only, because it enables backups
- [ ] Nowhere, profiling is required for RBAC
- [x] On API server, scheduler and controller manager, because profiling endpoints can leak internal details
- [ ] On kube-proxy only, because it speeds up routing

---

It is one of the CIS Benchmark recommendations.
