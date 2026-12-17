A compromised web container should not be able to modify its own binaries. What helps?

- [ ] imagePullPolicy: Never
- [ ] A NodePort Service
- [x] readOnlyRootFilesystem: true
- [ ] hostNetwork: true

---

A read-only root filesystem makes dropping or replacing files much harder.
