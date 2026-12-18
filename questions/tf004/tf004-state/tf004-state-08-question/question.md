What does `terraform state rm aws_instance.web` do?

- [ ] It destroys the real instance first, and then removes it from the state
- [ ] It removes the resource block from the configuration files, and keeps the state
- [x] It removes the resource from the state, but does not destroy the real instance
- [ ] It marks the instance as tainted, so it is replaced in the next apply

---

Terraform no longer manages that instance. A later plan would want to create it again if it is still in the configuration.
