What makes it possible for Terraform to manage AWS, Azure, GCP and SaaS services with the same workflow?

- [x] Providers, which are plugins that talk to each platform's API
- [ ] A separate Terraform binary for every cloud
- [ ] The state file, which contains the API clients
- [ ] Modules, which are compiled into the binary

---

The workflow is the same (`init`, `plan`, `apply`). Providers hold the platform-specific logic.
