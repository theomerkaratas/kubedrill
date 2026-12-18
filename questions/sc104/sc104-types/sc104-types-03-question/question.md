Where do you put a CRD so that Helm installs it before the templates?

- [ ] In `templates/crds/` with a hook
- [ ] In `charts/`
- [x] In the `crds/` directory
- [ ] In `values.yaml`

---

Files in `crds/` are plain YAML, with no templating.
