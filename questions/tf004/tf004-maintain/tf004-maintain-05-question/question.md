Which command makes Terraform replace one resource in the next apply?

- [ ] `terraform untaint <address>`
- [ ] `terraform state mv <address>`
- [x] `terraform apply -replace=<address>`
- [ ] `terraform plan -force`

---

It replaces the deprecated `terraform taint`.
