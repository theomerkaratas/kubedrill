What does it mean that the Kubernetes API is level-triggered for controllers?

- [x] A controller acts on the current state, so a missed event does not leave it wrong forever
- [ ] Events must be processed in exact order
- [ ] A controller runs only once
- [ ] Only one object can exist per kind

---

It is what makes reconciliation robust.
