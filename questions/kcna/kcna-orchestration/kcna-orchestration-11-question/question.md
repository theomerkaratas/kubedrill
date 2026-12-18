What is the difference between authentication and authorization in Kubernetes?

- [ ] Authentication encrypts the traffic, and authorization signs the requests
- [ ] They are the same step, which is carried out by two different components
- [x] Authentication verifies who you are, authorization decides what you may do
- [ ] Authorization happens before authentication, within the same API request

---

A request goes through authentication, then authorization (for example RBAC), then admission control.
