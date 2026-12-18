What does a Flux GitRepository resource define?

- [ ] The cluster to deploy to
- [ ] An approval workflow
- [x] A source: the Git repository, branch and interval to fetch, which other controllers use
- [ ] A container registry

---

Kustomization or HelmRelease resources then refer to the source and apply what is in it.
