A resource was created by hand. How do you bring it under Terraform management?

- [ ] Only write the resource block, Terraform finds it
- [ ] Run `terraform refresh`
- [x] Write the resource block, then import the real object into the state (with `terraform import` or an `import` block)
- [ ] Run `terraform taint` on it

---

Import adds it to the state. The configuration still has to describe it.
