What does state locking do?

- [x] It stops two operations from writing to the same state at the same time
- [ ] It encrypts the state file
- [ ] It prevents anyone from running `destroy`
- [ ] It locks the provider versions

---

If a lock cannot be taken, the command fails instead of corrupting the state.
