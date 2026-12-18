What does base64 encoding of Secret data protect against?

- [ ] Reading by cluster users who have the right to get the Secrets of a Namespace
- [ ] Theft of an etcd backup, since the values in the file are no longer readable
- [ ] Interception on the network between the kubelet and the API server
- [x] Nothing; it is only an encoding

---

Anyone can decode base64.
