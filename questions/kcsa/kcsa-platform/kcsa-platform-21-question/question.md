What does Falco use to detect suspicious behaviour?

- [ ] Signatures of container images
- [ ] Network policies
- [ ] The Kubernetes audit log only
- [x] Rules applied to kernel events such as system calls (via eBPF or a kernel module)

---

It can also consume Kubernetes audit events through a plugin. It detects, it does not prevent by itself.
