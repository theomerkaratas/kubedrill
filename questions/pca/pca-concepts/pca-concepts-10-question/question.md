Why is alerting on symptoms usually preferred over alerting on causes?

- [ ] Causes cannot be measured, because most systems don't expose their internal state
- [ ] Prometheus cannot evaluate rules that are based on causes, only those on symptoms
- [ ] Symptom alerts never need a threshold, since they fire when a request fails
- [x] Symptoms map to user impact, so alerts are fewer and more actionable

---

High CPU may be harmless. A rising error rate for users is not.
