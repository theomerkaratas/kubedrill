Which block declares which providers a configuration needs, and their versions?

- [ ] `provider_versions` at the very top of the main file
- [x] `required_providers` inside the `terraform` block
- [ ] `required_plugins` inside a `resource` block
- [ ] `versions` inside a `variable` block

---

Each entry has a `source` and a `version` constraint.
