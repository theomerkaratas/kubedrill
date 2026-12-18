What does an `import` block (Terraform 1.5 and later) have over the `terraform import` command?

- [ ] It also creates the real resource in the cloud if it does not exist yet
- [x] It is part of the configuration, so the import shows in the plan and is reviewed
- [ ] It works without a state file, because it reads the objects from the cloud
- [ ] It destroys the old resource and creates a new one with the same address

---

Run `terraform plan -generate-config-out=<file>` to let Terraform write a first version of the resource block.
