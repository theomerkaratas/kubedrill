Why use an external secrets manager with something like External Secrets Operator?

- [ ] It replaces TLS between the Pods, since the manager encrypts all of the traffic
- [ ] It makes Pods start without a kubelet, which reads the Secrets from the manager
- [ ] It removes the need for RBAC, as the manager decides who may read the values
- [x] The source of truth stays outside the cluster and values can be rotated centrally

---

The operator syncs values into Kubernetes Secrets.
