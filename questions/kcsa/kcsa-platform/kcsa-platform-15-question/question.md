Why use an external secrets manager with something like External Secrets Operator?

- [ ] It replaces TLS
- [ ] It makes Pods start without a kubelet
- [ ] It removes the need for RBAC
- [x] The source of truth stays outside the cluster and values can be rotated centrally

---

The operator syncs values into Kubernetes Secrets.
