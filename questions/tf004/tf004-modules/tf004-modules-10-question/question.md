What is the right way to publish a module in the public registry?

- [ ] Upload a zip file with the web console of any cloud platform, then tag it
- [ ] Any repository, if it contains a file named `module.json` at its root
- [ ] Run `terraform publish` in the directory of the module with a version tag
- [x] A public GitHub repo named `terraform-<provider>-<name>` with version tags

---

The registry reads the tags of the repository as versions, like `v1.0.0`.
