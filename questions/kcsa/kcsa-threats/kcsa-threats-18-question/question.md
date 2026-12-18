What is the risk of mounting /var/run/docker.sock (or another container runtime socket) into a Pod?

- [ ] The Pod can only read logs
- [x] The Pod can start privileged containers on the node, which is close to root access to the node
- [ ] The Pod can reach the API server through it
- [ ] It makes the Pod use more memory

---

Do not give workloads access to the runtime socket. Build images without it, for example with rootless builders.
