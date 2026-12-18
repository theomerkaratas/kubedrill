Which `kubectl` feature lets you attach a temporary debugging container to a running Pod?

- [x] kubectl debug (ephemeral containers)
- [ ] kubectl attach --new-container=debug
- [ ] kubectl patch pod --add-debug-container
- [ ] kubectl run --inject-container=debug

---

It is useful for images that have no shell, such as distroless ones.
