How can you validate a rules file before deploying it?

- [x] `promtool check rules rules.yml`
- [ ] `kubectl lint rules.yml`
- [ ] `alertmanager --dry-run rules.yml`
- [ ] `prometheus test rules.yml`

---

promtool can also unit-test rules with `promtool test rules`.
