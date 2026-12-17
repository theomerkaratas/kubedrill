Someone edits a Deployment by hand while Argo CD has self-heal enabled. What happens?

- [ ] Nothing is ever detected
- [ ] The change is committed to Git
- [x] The change is reverted to the state in Git
- [ ] The Application is deleted

---

Self-heal reconciles live drift back to the desired state.
