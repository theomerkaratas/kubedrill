You need resources in two AWS regions in one configuration. What do you use?

- [ ] Two separate state files in one directory
- [x] Two `provider "aws"` blocks, one with an `alias`, and `provider = aws.<alias>` on the resources that need it
- [ ] A `region` list in the `terraform` block
- [ ] A `for_each` on the provider block

---

The provider without alias is the default one, the aliased one is selected per resource or module.
