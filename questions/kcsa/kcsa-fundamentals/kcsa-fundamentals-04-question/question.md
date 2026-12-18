Which is NOT a way for Kubernetes to authenticate a request?

- [ ] X.509 client certificates that are signed by the CA of the cluster
- [x] Looking up a User object stored in the API
- [ ] OIDC tokens that are issued by an external identity provider
- [ ] ServiceAccount tokens that are signed by the API server for Pods

---

Kubernetes has no User resource; human identities come from outside.
