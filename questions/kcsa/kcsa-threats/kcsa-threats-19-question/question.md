Which RBAC permission is needed to run kubectl exec in a Pod?

- [x] create on the pods/exec subresource
- [ ] get on pods, together with the right to read their logs in the Namespace
- [ ] update on pods/log, which lets the user change the logs of the container
- [ ] list on Namespaces, since the exec command first has to look up the Namespace

---

Permissions on subresources such as pods/exec and pods/portforward should be given carefully.
