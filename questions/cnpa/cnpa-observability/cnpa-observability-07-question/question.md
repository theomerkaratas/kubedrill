How do you give a CI job access to a cloud account with the least long-lived risk?

- [ ] A shared root password that is kept in the vault of the platform team
- [x] Short-lived credentials obtained through OIDC workload identity
- [ ] An admin access key that is stored as a repository variable of the CI system
- [ ] A credential that is baked into the runner image, which only the CI jobs use

---

Federated tokens expire quickly and nothing permanent needs to be stored.
