How can you unit test alerting rules?

- [ ] `kubectl test alerts`
- [x] `promtool test rules` with a file of input series and expected alerts
- [ ] By restarting Alertmanager
- [ ] `amtool unit`

---

`promtool check rules` only validates the syntax.
