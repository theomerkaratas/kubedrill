When do admission controllers act on an API request?

- [ ] Before authentication, as the very first step for every API request
- [x] After authentication and authorization, before the object is saved
- [ ] Only when the kubelet starts a Pod that is running on the node
- [ ] Only for read requests such as get and list, not for writes

---

They can validate or mutate a request. Admission webhooks extend this.
