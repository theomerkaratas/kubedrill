You package a chart with `helm package .` but forgot to update its dependencies. What happens?

- [ ] The package silently contains the dependencies it needs
- [x] The package fails if `charts/` doesn't match the declared dependencies
- [ ] Helm downloads them later, when the chart is installed
- [ ] The package is created, but the missing dependencies are skipped silently

---

Use `--dependency-update` or run the update first.
