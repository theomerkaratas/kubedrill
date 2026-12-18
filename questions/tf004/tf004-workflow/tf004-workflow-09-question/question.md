What does `terraform apply -refresh-only` do?

- [ ] It recreates all the resources whose attributes have drifted in the cloud
- [ ] It deletes the real resources that have drifted from the configuration
- [x] Updates the state to match the real infrastructure, changing nothing real
- [ ] It only refreshes the provider plugins to the latest versions that exist

---

It replaces the old `terraform refresh` command and shows the drift before it is written to the state.
