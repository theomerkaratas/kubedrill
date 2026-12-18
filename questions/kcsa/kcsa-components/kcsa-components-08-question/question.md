Why should the scheduler's and controller manager's endpoints bind to 127.0.0.1 where possible?

- [ ] It enables audit logging for the requests that these components receive
- [ ] It makes scheduling faster, because requests do not leave the machine
- [ ] Kubernetes cannot route requests to other addresses on the control plane
- [x] They do not need to be reachable from the network

---

Not exposing a port removes it from the attack surface.
