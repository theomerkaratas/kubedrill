What protects the private key used to sign ServiceAccount tokens?

- [x] Restricting access to the control plane filesystem, since whoever has the key can mint tokens
- [ ] NetworkPolicies, which stop other Pods from reading the key over the network
- [ ] Nothing is needed, because the key is public and only used to check tokens
- [ ] Pod Security Admission, which blocks Pods that try to mount the key file

---

`sa.key` is as sensitive as a CA key.
