Which meta-argument creates several instances of one module call?

- [ ] `instances` in the `module` block of the root
- [ ] `repeat` in the `terraform` block of the root
- [x] `for_each` or `count` in the `module` block
- [ ] Modules cannot be repeated, you must copy the call

---

Since Terraform 0.13 modules support `count`, `for_each` and `depends_on`.
