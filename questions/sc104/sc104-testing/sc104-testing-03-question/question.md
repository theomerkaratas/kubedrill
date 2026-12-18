`helm upgrade` was interrupted, and now says `another operation is in progress`. What is a safe first step?

- [x] Check `helm history` and roll back to the last good revision
- [ ] Delete the namespace of the release and start again
- [ ] Run `helm install` again with the same name and values
- [ ] Change the chart version and run the upgrade once more

---

The release is stuck in a pending state, and a rollback usually clears it.
