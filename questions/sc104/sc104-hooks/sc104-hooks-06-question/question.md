What is the result of `helm uninstall web` for a Job that was created by a `post-install` hook, with no delete policy?

- [ ] The Job is deleted
- [ ] The Job is run again
- [ ] The uninstall fails
- [x] The Job stays, because Helm doesn't manage hook resources

---

Add a delete policy or `ttlSecondsAfterFinished` to clean it up.
