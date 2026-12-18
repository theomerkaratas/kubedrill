Which statement about a provider block is correct?

- [x] It configures a provider, such as its region, and is separate from `required_providers`
- [ ] It installs the provider and must come last in the file, after all the resources
- [ ] It must be repeated in every resource that uses the provider, with all its settings
- [ ] It is optional only for the `aws` provider, and required for all other providers

---

`required_providers` says what to install, the `provider` block says how to configure it.
