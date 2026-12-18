What makes it possible for Terraform to manage AWS, Azure, GCP and SaaS services with the same workflow?

- [x] Providers, which are plugins that talk to each platform's API
- [ ] A separate Terraform binary that you install for every cloud platform
- [ ] The state file, which contains the API clients for each platform
- [ ] Modules, which are compiled into the Terraform binary itself

---

The workflow is the same (`init`, `plan`, `apply`). Providers hold the platform-specific logic.
