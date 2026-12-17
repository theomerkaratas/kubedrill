Two NetworkPolicies select the same Pod. How do they combine?

- [ ] Only traffic allowed by both is allowed
- [ ] The one with the shorter name wins
- [ ] Only the oldest one applies
- [x] Their allow rules are added together

---

NetworkPolicies have no deny rules, so the result is the union.
