Which feature checks a rule on a resource before it is created, and stops with your error message?

- [ ] A `validate` block in the resource
- [ ] The `terraform fmt` command
- [x] A `precondition` in a `lifecycle` block
- [ ] An `assert` function

---

A `postcondition` checks after the resource is created or read. Variables have their own `validation` block.
