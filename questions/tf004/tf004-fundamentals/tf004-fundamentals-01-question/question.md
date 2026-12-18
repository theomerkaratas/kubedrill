Which block declares which providers a configuration needs, and their versions?

- [ ] `provider_versions` at the top of the file
- [x] `required_providers` inside the `terraform` block
- [ ] `required_plugins` inside a `resource` block
- [ ] `versions` inside `variable`

---

Each entry has a `source` and a `version` constraint.
