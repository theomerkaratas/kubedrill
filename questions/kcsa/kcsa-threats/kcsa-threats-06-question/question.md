Why should Pods be blocked from the cloud instance metadata endpoint?

- [ ] It disables autoscaling of the nodes, since the groups read their size from it
- [x] It may hand out credentials of the node's cloud identity
- [ ] It stores the logs of the Pods, which others could read with a simple request
- [ ] It slows down DNS for the Pod, because every name is first looked up there

---

SSRF to 169.254.169.254 is a well-known path to cloud credentials.
