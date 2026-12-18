Where does `terraform init` put the downloaded providers and modules?

- [ ] In the `/etc/terraform` directory of the machine
- [x] In the `.terraform` directory of the working directory
- [ ] In the `terraform.tfstate` file, next to the state
- [ ] In a `providers` folder next to each of the `.tf` files

---

The directory is a local cache and is not committed to version control.
