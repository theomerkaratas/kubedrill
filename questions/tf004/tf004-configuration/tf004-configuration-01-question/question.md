What is the difference between a `resource` block and a `data` block?

- [ ] A data block creates resources in the background
- [ ] A resource can only be read, a data source can be changed
- [ ] There is no difference, only the name
- [x] A resource is managed by Terraform. A data source only reads information about something that exists

---

A data source such as `data "aws_ami"` looks up values to use in your resources.
