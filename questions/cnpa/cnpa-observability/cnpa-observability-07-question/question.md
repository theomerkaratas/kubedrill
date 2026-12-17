How do you give a CI job access to a cloud account with the least long-lived risk?

- [ ] A shared root password
- [x] Short-lived credentials obtained through OIDC workload identity
- [ ] An admin access key stored as a repository variable
- [ ] A credential baked into the runner image

---

Federated tokens expire quickly and nothing permanent needs to be stored.
