Which meta-argument creates several instances of one module call?

- [ ] `instances` in the `module` block
- [ ] `repeat` in the `terraform` block
- [x] `for_each` or `count` in the `module` block
- [ ] Modules cannot be repeated

---

Since Terraform 0.13 modules support `count`, `for_each` and `depends_on`.
