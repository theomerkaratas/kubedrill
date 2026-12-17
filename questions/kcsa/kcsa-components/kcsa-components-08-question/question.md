Why should the scheduler's and controller manager's endpoints bind to 127.0.0.1 where possible?

- [ ] It enables audit logging
- [ ] It makes scheduling faster
- [ ] Kubernetes cannot route to other addresses
- [x] They do not need to be reachable from the network

---

Not exposing a port removes it from the attack surface.
