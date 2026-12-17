Which could give an attacker persistence through the API?

- [ ] An unused StorageClass
- [ ] A completed Job's logs
- [ ] A HorizontalPodAutoscaler at its maximum
- [x] A rogue mutating webhook that injects a container into new Pods

---

Admission webhooks run on every matching request and can silently alter workloads.
