What happens to the data of a PersistentVolume with reclaim policy Retain after its claim is deleted?

- [ ] The data is deleted immediately, and the volume goes back to the pool
- [x] The volume and its data are kept, and an administrator must reclaim it
- [ ] The volume is bound to the next matching claim automatically at once
- [ ] The volume is moved to another namespace, where an admin can use it

---

With Delete, the volume and the underlying storage are removed with the claim.
