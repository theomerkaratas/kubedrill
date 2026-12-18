What does `terraform state rm aws_instance.web` do?

- [ ] It destroys the instance and removes it from the state
- [ ] It removes the resource from the configuration
- [x] It removes the resource from the state, but does not destroy the real instance
- [ ] It marks the instance as tainted

---

Terraform no longer manages that instance. A later plan would want to create it again if it is still in the configuration.
