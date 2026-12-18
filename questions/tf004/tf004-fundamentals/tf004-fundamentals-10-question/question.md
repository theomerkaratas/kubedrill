Which statement about a provider block is correct?

- [x] It configures a provider, for example the region or the credentials source, and is separate from the `required_providers` entry
- [ ] It installs the provider and must come last in the file
- [ ] It must be repeated in every resource
- [ ] It is optional only for the `aws` provider

---

`required_providers` says what to install, the `provider` block says how to configure it.
