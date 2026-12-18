What is the advantage of short-lived credentials, such as projected ServiceAccount tokens, over long-lived ones?

- [ ] They never need to be refreshed, because the API server renews them by itself
- [x] A stolen credential is useful for a much shorter time
- [ ] They cannot be copied, since the kubelet binds each one to the node's disk
- [ ] They are not checked by the API server, and so each request is handled faster

---

Bound tokens also expire with the Pod and are tied to an audience.
