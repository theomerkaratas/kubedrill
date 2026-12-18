Where is a named template such as `web.fullname` usually defined?

- [ ] In `values.yaml`, under `named:`
- [ ] In `Chart.yaml`, under `templates:`
- [x] In `templates/_helpers.tpl`
- [ ] In the `charts/` directory

---

Files starting with `_` are not rendered as manifests.
