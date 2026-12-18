You run `terraform apply` twice in a row without changing anything. What happens the second time?

- [ ] Every resource is created a second time
- [ ] Every resource is destroyed and created again
- [ ] The apply fails because the resources exist
- [x] Terraform reports that no changes are needed

---

Terraform compares the configuration with the state, and they match. This is the idempotent behavior.
