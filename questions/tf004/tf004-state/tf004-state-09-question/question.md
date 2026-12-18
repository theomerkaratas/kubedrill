What should you do if the state is locked by a crashed run?

- [ ] Delete the state file in the backend and run `terraform apply` again from scratch
- [x] Make sure that no run is active, then use `terraform force-unlock <lock-id>`
- [ ] Run `terraform init -reconfigure` to release the lock, then apply again
- [ ] Use `-lock=false` from now on, so that a lock can never block anyone again

---

Releasing a lock that is still in use can corrupt the state.
