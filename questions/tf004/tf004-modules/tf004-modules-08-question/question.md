How does a child module get its provider configuration, if it has no provider blocks?

- [ ] It always uses a built-in default
- [x] It inherits the default provider configuration of the parent, or you pass `providers = {...}`
- [ ] It needs its own provider block, always
- [ ] It cannot use providers

---

Reusable modules should not contain provider blocks. Callers pass them.
