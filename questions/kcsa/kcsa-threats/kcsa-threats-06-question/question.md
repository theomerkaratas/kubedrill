Why should Pods be blocked from the cloud instance metadata endpoint?

- [ ] It disables autoscaling
- [x] It may hand out credentials of the node's cloud identity
- [ ] It stores Pod logs
- [ ] It slows down DNS

---

SSRF to 169.254.169.254 is a well-known path to cloud credentials.
