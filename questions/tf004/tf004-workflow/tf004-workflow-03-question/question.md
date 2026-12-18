What does `terraform validate` check?

- [x] That the configuration is syntactically valid and internally consistent, without contacting remote services
- [ ] That the real infrastructure matches the state
- [ ] That the cloud credentials are correct
- [ ] That the plan has no changes

---

It does not need credentials, so it also runs well in CI.
