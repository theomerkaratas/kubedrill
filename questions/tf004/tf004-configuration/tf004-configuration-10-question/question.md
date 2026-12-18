What is the best way to keep a database password out of the Terraform configuration?

- [ ] Put it in a variable default and commit the file
- [ ] Put it in a `locals` block
- [x] Read it at run time from a secrets manager such as Vault, and mark it sensitive
- [ ] Encode it with `base64encode` in the file

---

Secrets still end up in the state unless you use ephemeral or write-only values, so protect the state too.
