What does the Node authorizer do?

- [ ] It authorizes users based on their node of origin
- [ ] It authorizes access to node ports
- [x] It authorizes kubelets to read only the objects, such as Secrets and ConfigMaps, that relate to Pods scheduled on their own node
- [ ] It authorizes the scheduler to move Pods

---

It works together with the NodeRestriction admission plugin. Typical setting: --authorization-mode=Node,RBAC.
