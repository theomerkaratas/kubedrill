What does state locking do?

- [x] It stops two operations from writing to the same state at once
- [ ] It encrypts the state file with a key that only one person knows
- [ ] It prevents anyone from running `destroy` or `apply` on the workspace
- [ ] It locks the provider versions in the `.terraform.lock.hcl` file

---

If a lock cannot be taken, the command fails instead of corrupting the state.
