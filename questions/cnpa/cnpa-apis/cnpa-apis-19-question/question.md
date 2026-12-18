What does Server-Side Apply track with managedFields?

- [ ] The history of all versions of the object, so that changes can be undone
- [x] Which manager owns which fields of an object, so conflicts between tools are detected
- [ ] Which users may read the object, so that its fields are hidden from others
- [ ] The size of the object in etcd, so that large objects can be rejected

---

It makes it safe for several controllers and users to manage different parts of the same object.
