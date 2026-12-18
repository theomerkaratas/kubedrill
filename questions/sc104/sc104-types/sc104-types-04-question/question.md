You upgrade a chart that has a changed CRD in `crds/`. What does Helm do with it?

- [ ] Applies it with the other resources
- [x] Nothing, Helm doesn't upgrade CRDs from `crds/`
- [ ] Deletes and recreates it
- [ ] Asks you to confirm

---

CRDs are only installed when they don't exist yet.
