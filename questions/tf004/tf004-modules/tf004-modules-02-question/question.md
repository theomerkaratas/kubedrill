Which `source` values can a module have?

- [ ] Only the Terraform Registry
- [ ] Only a local directory
- [ ] Only a path inside the `.terraform` directory
- [x] A local path, the Terraform Registry, or a Git or other remote address

---

For example `./modules/vpc`, `terraform-aws-modules/vpc/aws` or `git::https://example.com/vpc.git?ref=v1.2.0`.
