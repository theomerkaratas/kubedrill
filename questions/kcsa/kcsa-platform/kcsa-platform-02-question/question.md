How can a cluster be made to run only images from the company registry?

- [ ] A LimitRange that sets the registries from which Pods may pull their images
- [ ] A readiness gate that holds Pods back until their image is checked by a person
- [x] An admission policy that validates image references
- [ ] A NetworkPolicy on the default Namespace that only allows traffic to the registry

---

ValidatingAdmissionPolicy, Kyverno or Gatekeeper can enforce this.
