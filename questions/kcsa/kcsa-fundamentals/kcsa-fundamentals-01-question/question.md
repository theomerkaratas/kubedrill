How is Pod Security Admission enabled for a Namespace?

- [ ] With a PodSecurityPolicy object
- [x] With pod-security.kubernetes.io labels on the Namespace
- [ ] With an annotation on each node
- [ ] With a flag on kube-proxy

---

PodSecurityPolicy was removed in 1.25; PSA uses Namespace labels.
