Which kubelet setting makes the kubelet ask the API server whether a request to its API is allowed?

- [ ] `failSwapOn: false`
- [ ] `readOnlyPort: 10255`
- [ ] `serializeImagePulls: true`
- [x] `authorization.mode: Webhook`

---

Webhook mode sends a SubjectAccessReview for every request to the kubelet API.
