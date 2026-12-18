Which control best limits data exfiltration from a compromised Pod?

- [ ] A higher replica count, so that the data is spread over several Pods
- [x] Default-deny egress NetworkPolicies with explicit allows
- [ ] A PodDisruptionBudget, which stops the controllers from evicting too many Pods
- [ ] A liveness probe, which restarts the container when it stops to answer

---

If the Pod cannot reach the outside, stolen data is harder to move.
