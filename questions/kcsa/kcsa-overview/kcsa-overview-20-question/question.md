What is a rootless container?

- [x] A container whose runtime and processes run without root privileges on the host
- [ ] A container without a file system of its own, which uses the one of the host
- [ ] A container that cannot use the network, and only talks to others through files
- [ ] A container that always runs as UID 0 inside, but maps to a user on the host

---

If the container is compromised, the attacker is not root on the host. It differs from simply setting a non-root USER inside the image.
