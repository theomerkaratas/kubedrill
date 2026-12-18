Why version a platform API, for example v1alpha1 and later v1?

- [ ] It makes the cluster smaller, because old versions of the API are removed
- [ ] It replaces documentation, as each version describes its own fields in detail
- [x] The API can evolve while existing users keep working
- [ ] Kubernetes deletes unversioned objects, such as Pods, when the API server restarts

---

Version names also signal how stable the contract is.
