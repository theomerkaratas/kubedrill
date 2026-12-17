In which order does the API server process a write request?

- [ ] Authorization, admission, authentication
- [x] Authentication, authorization, admission
- [ ] Authentication, admission, authorization
- [ ] Admission, authentication, authorization

---

Admission only sees requests that are already authenticated and authorized.
