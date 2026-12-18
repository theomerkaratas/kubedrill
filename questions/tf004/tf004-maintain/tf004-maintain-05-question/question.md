Which command makes Terraform replace one resource in the next apply?

- [ ] `terraform untaint <address>` before the apply
- [ ] `terraform state mv <address>` and then apply
- [x] `terraform apply -replace=<address>`
- [ ] `terraform plan -force <address>`

---

It replaces the deprecated `terraform taint`.
