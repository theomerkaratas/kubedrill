What does `helm rollback myrelease 1` do?

- [ ] Deletes the release
- [ ] Rolls back the chart repository
- [x] Returns the release to revision 1
- [ ] Shows the history of the release

---

Helm keeps a revision history for every release. The rollback itself creates a new revision.
