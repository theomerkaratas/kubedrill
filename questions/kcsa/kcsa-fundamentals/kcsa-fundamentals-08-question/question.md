How do you keep a Pod from receiving an API token it does not need?

- [ ] dnsPolicy: Default
- [ ] imagePullPolicy: Always
- [x] automountServiceAccountToken: false
- [ ] hostPID: false

---

It can be set on the ServiceAccount or on the Pod.
