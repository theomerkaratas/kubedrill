The state file should not be committed to version control. Why?

- [ ] It is always larger than the size that Git allows for a single file
- [x] It can contain secrets in plain text, and it changes with every apply
- [ ] It can only be read by Terraform Cloud and by the CLI of the owner
- [ ] It is always empty, and it is only filled by the first apply

---

Use a remote backend with access control and encryption.
