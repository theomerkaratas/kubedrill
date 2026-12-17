What is the main risk of allowing arbitrary hostPath volumes?

- [ ] DNS stops resolving
- [x] A Pod can read or modify files on the node
- [ ] Images cannot be cached
- [ ] PVCs can no longer bind

---

hostPath is a common route from container compromise to node compromise.
