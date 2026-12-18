You added a backend block to an existing project with local state. Which command moves the state?

- [ ] `terraform state push`
- [ ] `terraform apply -migrate`
- [x] `terraform init -migrate-state`
- [ ] `terraform refresh -backend`

---

Terraform asks if it should copy the existing state to the new backend.
