A child module needs a value from the root module. How does it get it?

- [x] The root passes it as an argument in the `module` block, which sets an input variable
- [ ] The child reads the variables of the root module directly, by their names
- [ ] The child reads the state of the root module through a hidden data source
- [ ] Terraform copies all the variables of the root module into every child module

---

Modules have their own scope. Inputs come in only through variables.
