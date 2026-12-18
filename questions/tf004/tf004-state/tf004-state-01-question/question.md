Where does Terraform keep its state by default?

- [ ] In the cloud provider's account, in a bucket of the project
- [x] In a local file `terraform.tfstate` in the working directory
- [ ] In the `.terraform` directory of the working directory only
- [ ] In the version control system, next to the configuration

---

This is the local backend. For teams, use a remote backend.
