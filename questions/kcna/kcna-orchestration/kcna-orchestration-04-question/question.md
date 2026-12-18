What is needed for an Ingress resource to have any effect?

- [ ] A NetworkPolicy
- [x] An Ingress controller running in the cluster
- [ ] A StatefulSet
- [ ] A LoadBalancer Service for every path

---

The Ingress object only holds rules. Controllers such as ingress-nginx or Traefik implement them.
