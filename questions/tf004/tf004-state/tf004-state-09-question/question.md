What should you do if the state is locked by a crashed run?

- [ ] Delete the state file
- [x] Make sure that nobody is running Terraform, then use `terraform force-unlock <lock-id>`
- [ ] Run `terraform init -reconfigure`
- [ ] Use `-lock=false` from now on

---

Releasing a lock that is still in use can corrupt the state.
