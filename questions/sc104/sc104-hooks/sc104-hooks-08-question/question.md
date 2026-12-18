A test Pod is created with `restartPolicy: Always`. What problem do you get?

- [ ] Nothing, it works the same
- [x] The Pod never completes, so the test can't finish
- [ ] The Pod is rejected by the API
- [ ] The test passes immediately

---

A test Pod should use `Never` or `OnFailure`.
