How do you select series whose `env` label is anything except `prod`?

- [ ] `up{env~"prod"}`
- [ ] `up{not env="prod"}`
- [ ] `up[env<>"prod"]`
- [x] `up{env!="prod"}`

---

The matchers are `=`, `!=`, `=~` and `!~`.
