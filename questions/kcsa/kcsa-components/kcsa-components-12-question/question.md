What is a safe way to distribute cluster access to a developer?

- [ ] The CA private key
- [ ] A copy of admin.conf
- [ ] A shared system:masters certificate
- [x] An individual, short-lived credential bound to least-privilege RBAC

---

admin credentials bypass least privilege and are hard to revoke.
