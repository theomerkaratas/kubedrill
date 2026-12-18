What is *drift*?

- [x] The real infrastructure no longer matches what the state and configuration describe, because something changed it outside of Terraform
- [ ] A provider that is out of date
- [ ] A plan that takes too long
- [ ] A module with too many variables

---

A plan detects drift by refreshing the state first, and proposes to change the resource back.
