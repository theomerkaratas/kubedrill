What happened to dockershim in Kubernetes 1.24?

- [ ] It became the default runtime of every new cluster that was created
- [x] It was removed, so Docker Engine is no longer a built-in runtime
- [ ] It was renamed to containerd, and is now a part of the kubelet binary
- [ ] It was moved into the scheduler, where it runs as a built-in plugin

---

Images built with Docker still run, because they follow the OCI image format. Use containerd or CRI-O as the runtime.
