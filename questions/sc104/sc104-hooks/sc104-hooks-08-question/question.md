A test Pod is created with `restartPolicy: Always`. What problem do you get?

- [ ] Nothing, it works the same as with the other policies
- [x] The Pod never completes, so the test can't finish
- [ ] The Pod is rejected by the API server at once
- [ ] The test passes immediately, without waiting for the Pod

---

A test Pod should use `Never` or `OnFailure`.
