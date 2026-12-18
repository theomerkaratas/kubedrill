What is the difference between authentication and authorization in Kubernetes?

- [ ] Authentication encrypts traffic, authorization signs it
- [ ] They are the same step
- [x] Authentication verifies who you are, authorization decides what you may do
- [ ] Authorization happens before authentication

---

A request goes through authentication, then authorization (for example RBAC), then admission control.
