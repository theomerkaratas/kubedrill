Why should the same built artifact be promoted through environments?

- [x] What reaches production is exactly what was tested
- [ ] It removes the need for staging, since the artifact has already been built once
- [ ] Kubernetes rejects new images that were not built in the cluster itself
- [ ] It makes Git smaller, because a single image replaces the other branches

---

Rebuilding per environment can introduce differences.
