How is Pod Security Admission enabled for a Namespace?

- [ ] With a PodSecurityPolicy object that is bound to the ServiceAccounts of the Namespace
- [x] With pod-security.kubernetes.io labels on the Namespace
- [ ] With an annotation on each node that lists the Namespaces that it may run
- [ ] With a flag on kube-proxy that tells it to check the Pods of each Namespace

---

PodSecurityPolicy was removed in 1.25; PSA uses Namespace labels.
