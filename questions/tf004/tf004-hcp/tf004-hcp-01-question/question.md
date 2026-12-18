Which block connects a configuration to HCP Terraform for state and runs?

- [ ] A `provider "hcp"` block inside the root module
- [ ] A `remote` resource that points to the workspace
- [ ] A `workspace` data source in the root module
- [x] The `cloud` block inside the `terraform` block

---

It names the organization and the workspace (or the workspaces by tag).
