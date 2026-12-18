How can you see the final rendered output together with the computed values, with no changes in the cluster?

- [x] `helm install web ./chart --dry-run --debug`
- [ ] `helm get all web`
- [ ] `helm lint --debug`
- [ ] `helm repo update`

---

`--debug` prints the computed values.
