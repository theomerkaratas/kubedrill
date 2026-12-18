How can you see the final rendered output together with the computed values, with no changes in the cluster?

- [x] `helm install web ./chart --dry-run --debug`
- [ ] `helm get all web` once the release is installed
- [ ] `helm lint --debug` with the values of the release
- [ ] `helm repo update`, then `helm search repo web`

---

`--debug` prints the computed values.
