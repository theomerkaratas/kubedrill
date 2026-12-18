What is a rootless container?

- [x] A container whose runtime and processes run without root privileges on the host
- [ ] A container without a file system
- [ ] A container that cannot use the network
- [ ] A container that always runs as UID 0 inside

---

If the container is compromised, the attacker is not root on the host. It differs from simply setting a non-root USER inside the image.
