Which control best limits data exfiltration from a compromised Pod?

- [ ] A higher replica count
- [x] Default-deny egress NetworkPolicies with explicit allows
- [ ] A PodDisruptionBudget
- [ ] A liveness probe

---

If the Pod cannot reach the outside, stolen data is harder to move.
