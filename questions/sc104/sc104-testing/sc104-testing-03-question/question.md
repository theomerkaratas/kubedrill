`helm upgrade` was interrupted, and now says `another operation is in progress`. What is a safe first step?

- [x] Check `helm history`, and roll back to the last deployed revision
- [ ] Delete the namespace
- [ ] Run `helm install` again with the same name
- [ ] Change the chart version

---

The release is stuck in a pending state, and a rollback usually clears it.
