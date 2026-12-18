What characterises immutable infrastructure?

- [ ] Servers can never be deleted, because every change must keep a record of them
- [ ] Patches are applied in place over SSH, and the change is recorded in a ticket
- [ ] Only read-only filesystems are allowed, so that nothing can be written on a host
- [x] Changes are made by replacing instances with new ones built from a new definition

---

Replacing instead of modifying keeps environments reproducible.
