Which setting makes Terraform ignore changes to an attribute that is changed outside of Terraform?

- [ ] `lifecycle { prevent_destroy = true }`
- [x] `lifecycle { ignore_changes = [<attribute>] }`
- [ ] `lifecycle { create_before_destroy = true }`
- [ ] `depends_on = [<attribute>]`

---

It is often used for tags that another system adds.
