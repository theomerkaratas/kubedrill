A chart is published with `appVersion: 2.4.1` and `version: 0.3.0`. Which one does `helm install --version` select?

- [x] The chart `version`, 0.3.0
- [ ] The `appVersion`, 2.4.1
- [ ] Both, if they are equal
- [ ] Neither, it needs a tag

---

`appVersion` only describes the application.
