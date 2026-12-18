What is the best way to keep a database password out of the Terraform configuration?

- [ ] Put it in a variable default, and commit the file to the repository
- [ ] Put it in a `locals` block, and mark the block sensitive
- [x] Read it from a secrets manager such as Vault at run time
- [ ] Encode it with `base64encode` in the configuration file

---

Secrets still end up in the state unless you use ephemeral or write-only values, so protect the state too.
