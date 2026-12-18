Which feature checks a rule on a resource before it is created, and stops with your error message?

- [ ] A `validate` block inside the resource itself
- [ ] The `terraform fmt` command with `-check`
- [x] A `precondition` in a `lifecycle` block
- [ ] An `assert` function in the expression block

---

A `postcondition` checks after the resource is created or read. Variables have their own `validation` block.
