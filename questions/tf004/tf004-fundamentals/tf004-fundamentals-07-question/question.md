Which command downloads a newer provider version that still matches the constraints, and updates the lock file?

- [ ] `terraform apply -upgrade`
- [ ] `terraform providers update`
- [ ] `terraform refresh`
- [x] `terraform init -upgrade`

---

A normal `init` keeps the versions that are in the lock file.
