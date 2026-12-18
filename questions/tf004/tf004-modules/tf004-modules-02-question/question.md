Which `source` values can a module have?

- [ ] Only the public Terraform Registry, because modules must be published there
- [ ] Only a local directory in the same repository as the root module
- [ ] Only a path inside the `.terraform` directory of the project
- [x] A local path, the Terraform Registry, or a Git or other remote address

---

For example `./modules/vpc`, `terraform-aws-modules/vpc/aws` or `git::https://example.com/vpc.git?ref=v1.2.0`.
