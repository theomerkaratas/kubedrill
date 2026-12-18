How does HCP Terraform handle credentials for cloud providers without long-lived secrets?

- [ ] It stores the passwords of your cloud console users in an encrypted workspace variable
- [ ] It uses the `~/.aws/credentials` file of the person who started the run
- [x] Dynamic provider credentials: a trust with the cloud and short-lived credentials per run
- [ ] It asks the user to type the credentials again before every single apply

---

It uses OIDC for AWS, Azure, GCP and Vault.
