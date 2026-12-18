What is the result of `helm uninstall web` for a Job that was created by a `post-install` hook, with no delete policy?

- [ ] The Job is deleted together with the other resources
- [ ] The Job is run again to clean up after itself
- [ ] The uninstall fails until the Job is removed by hand
- [x] The Job stays, because Helm doesn't manage hook resources

---

Add a delete policy or `ttlSecondsAfterFinished` to clean it up.
