What does a StatefulSet give its Pods that a Deployment does not?

- [ ] Automatic rollbacks
- [ ] Priority over other Pods
- [x] Stable, unique names and network identities, with their own persistent storage
- [ ] Access to the host network

---

Pods are named name-0, name-1 and so on, and keep their identity and volume when they are rescheduled.
