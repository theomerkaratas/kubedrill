What is the right way to publish a module in the public registry?

- [ ] Upload a zip file with the web console of any cloud
- [ ] Any repository, with a file `module.json`
- [ ] Run `terraform publish`
- [x] A public GitHub repository named `terraform-<provider>-<name>` with semantic version tags

---

The registry reads the tags of the repository as versions, like `v1.0.0`.
