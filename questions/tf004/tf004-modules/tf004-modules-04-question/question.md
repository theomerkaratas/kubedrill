How does the root module use a value from a child module?

- [ ] Directly, with `<name>.<resource>.<attribute>`
- [x] Through an output of the child module: `module.<name>.<output>`
- [ ] Through a variable of the root module
- [ ] The resources of the child module are in the namespace of the root

---

A module hides its resources. Only outputs are visible from the outside.
