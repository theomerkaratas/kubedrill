What does `terraform fmt` do?

- [ ] Checks that the resources of the configuration exist in the cloud
- [x] Rewrites the configuration files to the canonical style
- [ ] Converts the HCL files into JSON files of the same name
- [ ] Formats the state file so it is readable by humans

---

`terraform fmt -check` only reports files that need formatting, which is useful in CI.
