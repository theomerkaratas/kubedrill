You upgrade a chart that has a changed CRD in `crds/`. What does Helm do with it?

- [ ] Applies it together with the other resources of the chart
- [x] Nothing, Helm doesn't upgrade CRDs from `crds/`
- [ ] Deletes and recreates it with the new definition
- [ ] Asks you to confirm the change before it goes on

---

CRDs are only installed when they don't exist yet.
