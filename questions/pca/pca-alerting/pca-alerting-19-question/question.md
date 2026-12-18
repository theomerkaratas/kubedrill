How can you unit test alerting rules?

- [ ] `kubectl test alerts`, with the file of the rules that you want to check
- [x] `promtool test rules` with a file of input series and expected alerts
- [ ] By restarting Alertmanager, and watching which notifications it sends at start
- [ ] `amtool unit` with the file of the rules and a list of the expected alerts

---

`promtool check rules` only validates the syntax.
