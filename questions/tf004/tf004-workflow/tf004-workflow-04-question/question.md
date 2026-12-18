How do you save a plan so that apply runs exactly that plan?

- [ ] `terraform plan > tfplan`, then `terraform apply < tfplan`
- [ ] `terraform apply -save tfplan`
- [ ] `terraform plan -file=tfplan`, then `terraform apply -file=tfplan`
- [x] `terraform plan -out=tfplan`, then `terraform apply tfplan`

---

An apply of a saved plan does not ask for confirmation, and it fails if the state changed in between.
