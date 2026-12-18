Why take a baseline before rolling out a platform capability?

- [ ] Kubernetes requires it, and refuses to roll out a change without a baseline
- [ ] It reduces cardinality of the metrics, so that the monitoring costs less
- [x] Without it you cannot show whether the capability changed anything
- [ ] It makes rollbacks impossible, because the old values are replaced by it

---

Compare the same metric before and after.
