After encryption at rest is enabled, what happens to Secrets that already exist?

- [ ] They are deleted
- [x] They stay unencrypted until they are written again
- [ ] They are encrypted immediately in the background
- [ ] They become unreadable

---

Rewrite them, for example with `kubectl get secrets -A -o json | kubectl replace -f -`.
