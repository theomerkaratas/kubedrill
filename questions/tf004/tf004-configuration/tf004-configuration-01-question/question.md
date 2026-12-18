What is the difference between a `resource` block and a `data` block?

- [ ] A data block creates resources in the background, and a resource only reads them
- [ ] A resource can only be read by Terraform, and a data source can be changed
- [ ] There is no difference, only the name differs between the two block types
- [x] A resource is managed by Terraform, a data source only reads existing information

---

A data source such as `data "aws_ami"` looks up values to use in your resources.
