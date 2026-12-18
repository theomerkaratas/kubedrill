What happens after you add a new `module` block?

- [ ] Nothing, the module is found when you plan
- [ ] You must run `terraform validate -install`
- [ ] You must restart the provider
- [x] You have to run `terraform init` (or `terraform get`) so that the module is installed

---

Modules are downloaded into `.terraform/modules`.
