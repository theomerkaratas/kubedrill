The state file should not be committed to version control. Why?

- [ ] It is larger than Git allows
- [x] It can contain secrets in plain text, and it changes with every apply
- [ ] It can only be read by Terraform Cloud
- [ ] It is always empty

---

Use a remote backend with access control and encryption.
