What is a conversion webhook for a CRD used for?

- [ ] Converting YAML to JSON, so that older clients can still read the objects
- [ ] Validating the names of objects, so that they follow the rules of the platform
- [x] Converting objects between the versions of the custom resource, so that you can evolve the API
- [ ] Converting Pods into Deployments, so that the controller can scale them

---

Only one version is the storage version. The API server converts when clients ask for another.
