How does the immutable container approach help security?

- [ ] Containers cannot be started by attackers, as they are signed and read-only
- [x] A changed or vulnerable container is replaced by one from a rebuilt image, not patched in place
- [ ] It encrypts the container file system, so that its files can't be read on the host
- [ ] It blocks all network traffic of the container, apart from the calls to its own Service

---

A read-only root file system makes it also harder for an attacker to change a running container.
