What does it mean that the Kubernetes API is level-triggered for controllers?

- [x] A controller acts on the current state, so a missed event doesn't leave it wrong forever
- [ ] Events must be processed in the exact order in which they were created
- [ ] A controller runs only once for each object, and then ignores later changes
- [ ] Only one object can exist per kind, which keeps the state of a cluster simple

---

It is what makes reconciliation robust.
