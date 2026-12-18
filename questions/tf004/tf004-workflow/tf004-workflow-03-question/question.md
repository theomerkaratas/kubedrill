What does `terraform validate` check?

- [x] That the configuration is valid and consistent, without contacting remote services
- [ ] That the real infrastructure matches the state, by reading it from the cloud
- [ ] That the cloud credentials are correct and have enough permissions for the plan
- [ ] That the plan has no changes, so that nothing has to be applied to the cloud

---

It does not need credentials, so it also runs well in CI.
