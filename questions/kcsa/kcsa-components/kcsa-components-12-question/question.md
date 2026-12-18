What is a safe way to distribute cluster access to a developer?

- [ ] The private key of the CA, so that the developer can issue their own certificates
- [ ] A copy of admin.conf, which has the credentials of the cluster administrator
- [ ] A shared system:masters certificate, which the whole team of developers uses
- [x] An individual, short-lived credential bound to least-privilege RBAC

---

admin credentials bypass least privilege and are hard to revoke.
