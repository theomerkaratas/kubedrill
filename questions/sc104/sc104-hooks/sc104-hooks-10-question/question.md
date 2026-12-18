Which hook would you use to back up data before `helm uninstall` removes a release?

- [ ] `post-delete`
- [ ] `pre-install`
- [ ] `pre-upgrade`
- [x] `pre-delete`

---

`pre-delete` runs before any resource is removed.
