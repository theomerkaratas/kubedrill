A child module needs a value from the root module. How does it get it?

- [x] The root passes it as an argument in the `module` block, which sets an input variable of the child
- [ ] The child reads the root's variables directly
- [ ] The child reads the root's state
- [ ] Terraform copies all root variables into the child

---

Modules have their own scope. Inputs come in only through variables.
