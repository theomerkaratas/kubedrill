How long does the data in an emptyDir volume live?

- [ ] Forever, until somebody deletes it from the node
- [ ] Until the container restarts or crashes
- [ ] Until the whole Namespace is deleted
- [x] As long as the Pod runs on that node

---

It survives container restarts but is deleted when the Pod is removed from the node.
