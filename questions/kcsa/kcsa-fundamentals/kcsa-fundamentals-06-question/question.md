Why is granting "list" on Secrets dangerous?

- [ ] It restarts the Pods that use the Secrets, so that they pick up new values
- [ ] It allows deleting Namespaces, because their Secrets are listed with them
- [x] The response includes the Secrets' contents
- [ ] It disables encryption at rest, as the list call returns the data decrypted

---

list and watch return full objects, including data.
