What is the security effect of imagePullPolicy: Always?

- [x] The kubelet checks the registry, using the Pod's credentials, every time a container starts, and not just uses a cached image
- [ ] Images are scanned before each start
- [ ] Images are never cached on the node
- [ ] The image signature is always verified

---

Without it, another Pod on the same node could use a private image that was already pulled.
