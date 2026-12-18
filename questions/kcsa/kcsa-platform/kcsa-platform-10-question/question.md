How should private connectivity to the Kubernetes API of a production cluster usually be arranged?

- [ ] Publish it through a NodePort on every worker, with a firewall for the port range
- [x] Restrict it to private networks or an allow list, in addition to authentication
- [ ] Expose it to the internet with anonymous access, so that the monitoring can read it
- [ ] Share one kubeconfig by email with all of the people who work on the cluster

---

Network restrictions add a layer in front of authentication.
