Where do you configure a remote backend?

- [ ] In a `provider` block at the top of the root module
- [ ] In a variable named `backend`, set in `terraform.tfvars`
- [ ] In the `.terraform.lock.hcl` file, next to the providers
- [x] In a `backend` block inside the `terraform` block

---

For example `terraform { backend "s3" { ... } }`.
