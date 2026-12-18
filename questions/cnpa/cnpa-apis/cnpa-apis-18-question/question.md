What is a conversion webhook for a CRD used for?

- [ ] Converting YAML to JSON
- [ ] Validating the names of objects
- [x] Converting objects between the versions of the custom resource, so that you can evolve the API
- [ ] Converting Pods into Deployments

---

Only one version is the storage version. The API server converts when clients ask for another.
