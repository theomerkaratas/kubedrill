Why is a wildcard (*) for verbs or resources in a Role or ClusterRole dangerous?

- [ ] It makes the Role invalid, as the API server rejects every rule with a wildcard
- [x] It grants every present and future permission of that kind, which usually is much more than needed
- [ ] It only works for the admin user, and has no effect for other subjects of the cluster
- [ ] It disables audit logging for the requests that the Role allows in a Namespace

---

Least privilege means naming the exact verbs and resources.
