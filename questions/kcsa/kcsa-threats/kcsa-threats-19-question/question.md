Which RBAC permission is needed to run kubectl exec in a Pod?

- [x] create on the pods/exec subresource
- [ ] get on pods
- [ ] update on pods/log
- [ ] list on Namespaces

---

Permissions on subresources such as pods/exec and pods/portforward should be given carefully.
