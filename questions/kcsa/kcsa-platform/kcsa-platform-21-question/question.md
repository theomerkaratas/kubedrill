What does Falco use to detect suspicious behaviour?

- [ ] Signatures of container images, which are compared with those of known malware
- [ ] Network policies, which tell it which connections of a Pod are not expected
- [ ] The Kubernetes audit log only, in which it looks for requests to the API server
- [x] Rules applied to kernel events such as system calls (via eBPF or a kernel module)

---

It can also consume Kubernetes audit events through a plugin. It detects, it does not prevent by itself.
