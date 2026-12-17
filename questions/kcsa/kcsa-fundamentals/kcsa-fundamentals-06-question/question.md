Why is granting "list" on Secrets dangerous?

- [ ] It restarts Pods using them
- [ ] It allows deleting Namespaces
- [x] The response includes the Secrets' contents
- [ ] It disables encryption at rest

---

list and watch return full objects, including data.
