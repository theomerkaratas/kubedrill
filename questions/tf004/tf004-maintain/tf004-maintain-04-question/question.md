How do you turn on detailed logging for a run?

- [ ] Run `terraform -verbose` with the command that you want to follow
- [ ] Add `log = true` to the `terraform` block of the configuration
- [ ] Set the variable `debug` in `terraform.tfvars`
- [x] Set the environment variable `TF_LOG`, for example to `TRACE`

---

`TF_LOG_PATH` writes the log to a file. The levels are `TRACE`, `DEBUG`, `INFO`, `WARN` and `ERROR`.
