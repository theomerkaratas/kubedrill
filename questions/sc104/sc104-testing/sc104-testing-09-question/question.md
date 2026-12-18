What does `helm test web` report when a test Pod exits with a non-zero code?

- [ ] The release is rolled back to the previous revision at once
- [ ] The test is retried forever until the Pod succeeds
- [x] The test fails, and the command exits with an error
- [ ] Nothing, it only prints the log of the test Pod

---

A success is exit code 0.
