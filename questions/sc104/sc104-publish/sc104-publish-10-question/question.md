What do you check before you publish a new version?

- [ ] The chart name is in capital letters
- [x] `helm lint` and `helm template` pass, and the version was increased
- [ ] The `charts/` folder is empty
- [ ] The values file is signed

---

Linting and rendering catch most mistakes before users see them.
