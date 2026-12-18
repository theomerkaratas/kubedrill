What is the main risk of allowing arbitrary hostPath volumes?

- [ ] DNS stops resolving the names of Services for all Pods on the node
- [x] A Pod can read or modify files on the node
- [ ] Images cannot be cached on the node, so each Pod pulls its own copy
- [ ] PersistentVolumeClaims can no longer bind to the volumes of other nodes

---

hostPath is a common route from container compromise to node compromise.
