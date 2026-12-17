How should private connectivity to the Kubernetes API of a production cluster usually be arranged?

- [ ] Publish it through a NodePort on every worker
- [x] Restrict it to private networks or an allow list, in addition to authentication
- [ ] Expose it to the internet with anonymous access
- [ ] Share one kubeconfig by email

---

Network restrictions add a layer in front of authentication.
