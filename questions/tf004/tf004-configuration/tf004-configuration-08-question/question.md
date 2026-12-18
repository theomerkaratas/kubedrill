Variable values come from several places. Which one has the highest precedence?

- [x] `-var` and `-var-file` on the command line
- [ ] Environment variables named `TF_VAR_<name>`
- [ ] The `terraform.tfvars` file
- [ ] The default in the variable block

---

From lowest to highest: default, `TF_VAR_` environment, `terraform.tfvars`, `*.auto.tfvars`, then `-var` and `-var-file`.
