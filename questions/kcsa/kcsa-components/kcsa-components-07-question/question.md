Which flag gives each controller in the controller manager its own credentials?

- [ ] --leader-elect, which gives only the leader of the replicas the right to act
- [x] --use-service-account-credentials
- [ ] --allocate-node-cidrs, which assigns each node its own range of Pod addresses
- [ ] --bind-address, which sets the interface on which the secure port listens

---

Each controller then runs with only the RBAC permissions it needs.
