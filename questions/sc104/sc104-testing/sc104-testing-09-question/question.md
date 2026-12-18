What does `helm test web` report when a test Pod exits with a non-zero code?

- [ ] The release is rolled back
- [ ] The test is retried forever
- [x] The test fails, and the command exits with an error
- [ ] Nothing, it only prints the log

---

A success is exit code 0.
