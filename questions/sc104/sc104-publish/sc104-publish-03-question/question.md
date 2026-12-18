You changed a chart, but didn't change `version` in `Chart.yaml`. Why is this a problem?

- [x] Users and repositories treat the same version as the same content
- [ ] `helm package` refuses to run
- [ ] The signature becomes invalid on its own
- [ ] Kubernetes rejects the manifests

---

Published versions must be immutable.
