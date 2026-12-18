How does HCP Terraform handle credentials for cloud providers without long-lived secrets?

- [ ] It stores the passwords of your cloud console
- [ ] It uses your local `~/.aws/credentials`
- [x] Dynamic provider credentials: a trust relationship with the cloud, and short-lived credentials per run
- [ ] It asks for them with every apply

---

It uses OIDC for AWS, Azure, GCP and Vault.
