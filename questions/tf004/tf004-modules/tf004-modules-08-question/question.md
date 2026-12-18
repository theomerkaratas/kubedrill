How does a child module get its provider configuration, if it has no provider blocks?

- [ ] It always uses a built-in default configuration that Terraform ships with
- [x] It inherits the default provider of the parent, or you pass `providers = {...}`
- [ ] It needs its own provider block in the child module, in every single case
- [ ] It cannot use providers at all, only the built-in functions of Terraform

---

Reusable modules should not contain provider blocks. Callers pass them.
