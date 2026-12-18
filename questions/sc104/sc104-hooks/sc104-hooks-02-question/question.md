A hook Job fails. What does Helm do with the release?

- [ ] It ignores the failure
- [ ] It deletes the Job and continues
- [ ] It rolls back to the previous chart version silently
- [x] The operation fails, and the release is marked failed

---

Helm waits for a hook Job to complete.
