How do you keep a Pod from receiving an API token it does not need?

- [ ] dnsPolicy: Default, which makes the Pod use the resolver of the node
- [ ] imagePullPolicy: Always, which makes the kubelet pull the image at every start
- [x] automountServiceAccountToken: false
- [ ] hostPID: false, which keeps the Pod out of the process namespace of the node

---

It can be set on the ServiceAccount or on the Pod.
