Which technology gives a container stronger isolation by running it behind a user-space kernel?

- [ ] CoreDNS
- [x] gVisor
- [ ] kube-proxy
- [ ] Fluent Bit

---

gVisor intercepts syscalls; Kata Containers uses lightweight VMs for a similar goal.
