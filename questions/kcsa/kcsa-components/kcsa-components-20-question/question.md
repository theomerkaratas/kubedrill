Where is `--profiling=false` recommended for control plane components, and why?

- [ ] On etcd only, because profiling there enables backups of its data directory
- [ ] Nowhere, because profiling is required for RBAC to evaluate all of its rules
- [x] On the API server, scheduler and controller manager, because profiling can leak internals
- [ ] On kube-proxy only, because turning it off speeds up the routing of the Services

---

It is one of the CIS Benchmark recommendations.
