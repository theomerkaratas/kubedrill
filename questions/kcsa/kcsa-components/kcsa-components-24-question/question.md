What does the Node authorizer do?

- [ ] It authorizes users based on the node that their request comes from, by its address
- [ ] It authorizes access to node ports, so that Services can be reached from outside
- [x] It authorizes kubelets to read only the objects, such as Secrets, of Pods on their node
- [ ] It authorizes the scheduler to move Pods between nodes when a node is under pressure

---

It works together with the NodeRestriction admission plugin. Typical setting: --authorization-mode=Node,RBAC.
