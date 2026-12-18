What does `terraform state mv` do?

- [ ] It moves the real resource to another region
- [x] It changes the address of a resource in the state, for example after a rename in the configuration
- [ ] It copies the state to another backend
- [ ] It moves the configuration files

---

It stops Terraform from destroying and recreating a resource that you only renamed. A `moved` block does the same in the configuration.
