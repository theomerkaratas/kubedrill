What happens after you add a new `module` block?

- [ ] Nothing, because the module is found automatically when you plan
- [ ] You must run `terraform validate -install` to download the module
- [ ] You must restart the provider plugin before you can run a plan
- [x] Run `terraform init` (or `terraform get`) to install the module

---

Modules are downloaded into `.terraform/modules`.
