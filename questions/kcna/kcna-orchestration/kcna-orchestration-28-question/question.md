What happens to the data of a PersistentVolume with reclaim policy Retain after its claim is deleted?

- [ ] The data is deleted immediately
- [x] The volume and its data are kept, and an administrator must reclaim it
- [ ] The volume is bound to the next claim automatically
- [ ] The volume is moved to another namespace

---

With Delete, the volume and the underlying storage are removed with the claim.
