Which responsibility belongs to CI rather than CD?

- [x] Compiling, unit testing and publishing an artifact
- [ ] Shifting production traffic to a new version in steps, while watching its metrics
- [ ] Reconciling the live cluster with the desired state that is kept in Git
- [ ] Detecting configuration drift between the cluster and the repository

---

CI produces the artifact; CD gets it running in environments.
