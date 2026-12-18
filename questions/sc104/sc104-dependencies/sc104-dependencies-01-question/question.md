You added a dependency to `Chart.yaml`, but `charts/` is empty. What do you run?

- [ ] `helm dependency add`
- [ ] `helm repo update`
- [ ] `helm package --fetch`
- [x] `helm dependency update`

---

It downloads the charts into `charts/` and writes `Chart.lock`.
