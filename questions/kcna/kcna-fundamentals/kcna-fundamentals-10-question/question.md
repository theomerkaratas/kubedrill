What does a StatefulSet give its Pods that a Deployment does not?

- [ ] Automatic rollbacks when a new version fails its health checks
- [ ] Priority over all the other Pods that run in the namespace
- [x] Stable names and network identities, with their own storage
- [ ] Access to the network of the host node, using its own IP address

---

Pods are named name-0, name-1 and so on, and keep their identity and volume when they are rescheduled.
