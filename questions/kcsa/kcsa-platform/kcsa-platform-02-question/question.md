How can a cluster be made to run only images from the company registry?

- [ ] A LimitRange
- [ ] A readiness gate
- [x] An admission policy that validates image references
- [ ] A NetworkPolicy on the default Namespace

---

ValidatingAdmissionPolicy, Kyverno or Gatekeeper can enforce this.
