What does `terraform apply -refresh-only` do?

- [ ] It recreates all resources
- [ ] It deletes the resources that drifted
- [x] It updates the state to match the real infrastructure, without changing the infrastructure
- [ ] It only refreshes the provider plugins

---

It replaces the old `terraform refresh` command and shows the drift before it is written to the state.
