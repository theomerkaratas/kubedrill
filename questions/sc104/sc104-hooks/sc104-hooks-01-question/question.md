You need to run a database migration before the new version of the app is rolled out on every upgrade. Which annotation do you use?

- [x] `helm.sh/hook: pre-upgrade`
- [ ] `helm.sh/hook: post-upgrade`
- [ ] `helm.sh/hook: pre-install`
- [ ] `helm.sh/hook: test`

---

A `pre-upgrade` hook runs before the resources are changed.
