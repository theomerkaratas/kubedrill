A compromised web container should not be able to modify its own binaries. What helps?

- [ ] imagePullPolicy: Never, which stops the kubelet from replacing the image
- [ ] A NodePort Service, which gives the container a stable port on every node
- [x] readOnlyRootFilesystem: true
- [ ] hostNetwork: true, which makes the container use the network of the node

---

A read-only root filesystem makes dropping or replacing files much harder.
