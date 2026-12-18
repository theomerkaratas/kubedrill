How do you use the same label block in several templates without repeating it?

- [ ] Copy the block into each file with a script before packaging
- [ ] Add it as a value in `values.yaml` and print it with `.Values`
- [ ] Use `lookup` to read it from another template
- [x] In a named template with `define`, used with `include`

---

This is the usual pattern for labels and names.
