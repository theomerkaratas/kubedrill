What is *drift*?

- [x] The real infrastructure no longer matches the state, because it changed outside Terraform
- [ ] A provider that is out of date and has not received an update for a long time
- [ ] A plan that takes far too long to finish, because the dependency graph is so large
- [ ] A module with too many variables and outputs, so that the plan is hard to read

---

A plan detects drift by refreshing the state first, and proposes to change the resource back.
