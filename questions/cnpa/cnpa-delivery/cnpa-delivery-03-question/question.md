Someone edits a Deployment by hand while Argo CD has self-heal enabled. What happens?

- [ ] Nothing is ever detected, because Argo CD only compares on a manual sync
- [ ] The change is committed to Git by Argo CD, so the repository follows the cluster
- [x] The change is reverted to the state in Git
- [ ] The Application is deleted, and the objects that it manages are removed as well

---

Self-heal reconciles live drift back to the desired state.
