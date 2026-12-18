What does a NetworkPolicy with podSelector {} and policyTypes [Ingress] and no rules do?

- [ ] Denies all egress cluster-wide, for every Pod of each of the Namespaces
- [ ] Allows all ingress to the Pods, as the policy has no rules that would block it
- [ ] Deletes the existing connections' Pods, so that all of them are started again
- [x] Denies all ingress to the Pods in that Namespace

---

It selects every Pod and allows nothing in.
