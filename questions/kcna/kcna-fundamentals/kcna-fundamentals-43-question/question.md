What happened to dockershim in Kubernetes 1.24?

- [ ] It became the default runtime
- [x] It was removed, so Docker Engine is no longer a built-in runtime
- [ ] It was renamed to containerd
- [ ] It was moved to the scheduler

---

Images built with Docker still run, because they follow the OCI image format. Use containerd or CRI-O as the runtime.
