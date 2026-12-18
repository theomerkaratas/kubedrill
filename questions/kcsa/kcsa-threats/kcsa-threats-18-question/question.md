What is the risk of mounting /var/run/docker.sock (or another container runtime socket) into a Pod?

- [ ] The Pod can only read the logs of the other containers that run on the node
- [x] The Pod can start privileged containers on the node, which is close to root there
- [ ] The Pod can reach the API server through the socket, with the rights of the node
- [ ] It makes the Pod use more memory, because the runtime keeps its state in the Pod

---

Do not give workloads access to the runtime socket. Build images without it, for example with rootless builders.
