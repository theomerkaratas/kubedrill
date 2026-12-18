What does `terraform state mv` do?

- [ ] It moves the real resource to another region or account of the provider
- [x] It changes the address of a resource in the state, for example after a rename
- [ ] It copies the state to another backend and deletes the local file
- [ ] It moves the configuration files to another directory of the project

---

It stops Terraform from destroying and recreating a resource that you only renamed. A `moved` block does the same in the configuration.
