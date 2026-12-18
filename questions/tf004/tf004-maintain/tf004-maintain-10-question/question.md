A tag was changed outside of Terraform, and you want the state to take the new value without changing anything real. What do you use?

- [ ] `terraform destroy -target`
- [x] `terraform apply -refresh-only`
- [ ] `terraform import` for each resource
- [ ] `terraform fmt` on the configuration

---

It writes the real values into the state after you approve them.
