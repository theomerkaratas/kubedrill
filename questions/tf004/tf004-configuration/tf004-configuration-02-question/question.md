How do you refer to the attribute `id` of the resource `aws_instance` named `web`?

- [ ] `resource.aws_instance.web.id`
- [ ] `web.aws_instance.id`
- [x] `aws_instance.web.id`
- [ ] `aws_instance[web].id`

---

The pattern is `<type>.<name>.<attribute>`. A data source adds a prefix: `data.<type>.<name>.<attribute>`.
