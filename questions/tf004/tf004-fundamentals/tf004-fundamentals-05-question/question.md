You need resources in two AWS regions in one configuration. What do you use?

- [ ] Two separate state files in one directory, one for each region
- [x] Two `provider "aws"` blocks, one with an `alias`, and `provider = aws.<alias>`
- [ ] A `region` list in the `terraform` block, used by every resource
- [ ] A `for_each` on the provider block, with one entry per region

---

The provider without alias is the default one, the aliased one is selected per resource or module.
