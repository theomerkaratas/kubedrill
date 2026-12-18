Which could give an attacker persistence through the API?

- [ ] An unused StorageClass that points to a provisioner which the attacker controls
- [ ] The logs of a completed Job, which are kept for the attacker to read later
- [ ] A HorizontalPodAutoscaler at its maximum, which keeps all of its replicas alive
- [x] A rogue mutating webhook that injects a container into new Pods

---

Admission webhooks run on every matching request and can silently alter workloads.
