What is the `status` of a custom resource for?

- [ ] Holding the CRD schema that the API server uses to validate new objects
- [x] Reporting the observed state, written by the controller
- [ ] Storing the user's desired state, which a controller reads and then applies
- [ ] Listing the cluster nodes on which the controller currently runs its work

---

`spec` is what is wanted, `status` is what is.
