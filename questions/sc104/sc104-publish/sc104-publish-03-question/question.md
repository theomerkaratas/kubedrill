You changed a chart, but didn't change `version` in `Chart.yaml`. Why is this a problem?

- [x] Users and repositories treat the same version as the same content
- [ ] `helm package` refuses to run until the version is increased
- [ ] The signature becomes invalid on its own, after some days
- [ ] Kubernetes rejects the manifests of a chart with an old version

---

Published versions must be immutable.
