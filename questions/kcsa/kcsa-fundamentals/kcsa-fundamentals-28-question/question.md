What is the security effect of imagePullPolicy: Always?

- [x] The kubelet checks the registry, using the Pod's credentials, each time a container starts
- [ ] Images are scanned for vulnerabilities by the kubelet before each start of a container
- [ ] Images are never cached on the node, so each container has its own fresh copy of one
- [ ] The image signature is always verified by the runtime before each start of a container

---

Without it, another Pod on the same node could use a private image that was already pulled.
