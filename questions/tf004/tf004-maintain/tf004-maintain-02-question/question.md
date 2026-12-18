What does an `import` block (Terraform 1.5 and later) have over the `terraform import` command?

- [ ] It also generates the real resource
- [x] It is part of the configuration, so the import is shown in the plan and reviewed before it runs
- [ ] It works without a state
- [ ] It destroys the old resource

---

Run `terraform plan -generate-config-out=<file>` to let Terraform write a first version of the resource block.
