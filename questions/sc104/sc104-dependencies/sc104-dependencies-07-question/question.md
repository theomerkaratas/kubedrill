You package a chart with `helm package .` but forgot to update its dependencies. What happens?

- [ ] The package silently contains the dependencies
- [x] The package fails if `charts/` doesn't match the declared dependencies
- [ ] Helm downloads them during the install
- [ ] The package is created, and the dependencies are skipped

---

Use `--dependency-update` or run the update first.
