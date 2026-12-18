What does a Flux GitRepository resource define?

- [ ] The cluster to deploy to, and the credentials that Flux needs to reach it
- [ ] An approval workflow, which a person has to complete before each sync
- [x] A source: the Git repository, branch and interval to fetch, which other controllers use
- [ ] A container registry that Flux pulls the images from, with its credentials

---

Kustomization or HelmRelease resources then refer to the source and apply what is in it.
