Where do you configure a remote backend?

- [ ] In a `provider` block
- [ ] In a variable named `backend`
- [ ] In the `.terraform.lock.hcl` file
- [x] In a `backend` block inside the `terraform` block

---

For example `terraform { backend "s3" { ... } }`.
