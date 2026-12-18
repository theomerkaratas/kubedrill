A resource was created by hand. How do you bring it under Terraform management?

- [ ] Only write the resource block, and Terraform finds the object by itself
- [ ] Run `terraform refresh` after writing the resource block
- [x] Write the resource block, then import the object into the state
- [ ] Run `terraform taint` on the resource block, then apply

---

Import adds it to the state. The configuration still has to describe it.
