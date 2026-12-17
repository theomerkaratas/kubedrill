What protects the private key used to sign ServiceAccount tokens?

- [x] Restricting access to the control plane filesystem, since whoever has the key can mint valid tokens
- [ ] NetworkPolicies
- [ ] Nothing is needed, the key is public
- [ ] Pod Security Admission

---

`sa.key` is as sensitive as a CA key.
