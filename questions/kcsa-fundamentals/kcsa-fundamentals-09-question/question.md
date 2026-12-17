What does a NetworkPolicy with podSelector {} and policyTypes [Ingress] and no rules do?

- [ ] Denies all egress cluster-wide
- [ ] Allows all ingress
- [ ] Deletes existing connections' Pods
- [x] Denies all ingress to the Pods in that Namespace

---

It selects every Pod and allows nothing in.
