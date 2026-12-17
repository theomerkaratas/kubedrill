Which kubelet authorization mode should be avoided?

- [ ] Delegating to the API server via SubjectAccessReview
- [x] AlwaysAllow
- [ ] Webhook with x509 client authentication
- [ ] Webhook

---

AlwaysAllow lets anyone who can reach the kubelet API use it.
