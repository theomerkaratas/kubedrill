What is needed for an Ingress resource to have any effect?

- [ ] A NetworkPolicy that allows the Ingress traffic
- [x] An Ingress controller running in the cluster
- [ ] A StatefulSet for each backend of the Ingress
- [ ] A LoadBalancer Service for every single path

---

The Ingress object only holds rules. Controllers such as ingress-nginx or Traefik implement them.
