What do you check before you publish a new version?

- [ ] The chart name is in capital letters and under 20 characters
- [x] `helm lint` and `helm template` pass, and the version was raised
- [ ] The `charts/` folder is empty, so no dependency is vendored in
- [ ] The values file is signed with a PGP key of the team

---

Linting and rendering catch most mistakes before users see them.
