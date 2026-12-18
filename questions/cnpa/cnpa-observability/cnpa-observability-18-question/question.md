How is soft multi-tenancy commonly built on one cluster?

- [ ] Disabling authentication inside the cluster, so that all teams can reach all objects
- [ ] One shared admin kubeconfig that every team uses for its own Namespace
- [ ] A single Namespace for everyone, with labels that tell the teams apart
- [x] Namespaces with RBAC, quotas and NetworkPolicies

---

Stronger isolation can require virtual or separate clusters.
