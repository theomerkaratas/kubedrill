Which label key enables the enforce mode of Pod Security Admission for a Namespace?

- [ ] security.kubernetes.io/enforce-mode, which is read by the API server on admission
- [ ] psp.kubernetes.io/enforce, which is the label that replaced PodSecurityPolicy
- [x] pod-security.kubernetes.io/enforce
- [ ] kubernetes.io/pod-security-enforce, which is set by the admins of the cluster

---

The value is the level: privileged, baseline or restricted. There are also audit and warn labels.
