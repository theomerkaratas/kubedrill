A resource must wait for another one, and there is no reference between them. What do you add?

- [ ] A `lifecycle` block with `wait = true`
- [ ] The `-parallelism=1` flag
- [ ] A `provisioner` that sleeps
- [x] `depends_on` with the other resource

---

Most dependencies are implicit, through references. Use `depends_on` only when there is a hidden one.
