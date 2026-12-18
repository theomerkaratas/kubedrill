What does `{{ .Values.image.repository }}:{{ .Values.image.tag | default .Chart.AppVersion }}` give when `tag` isn't set and `appVersion` is `3.1.0`?

- [ ] `<repository>:`
- [x] `<repository>:3.1.0`
- [ ] `<repository>:latest`
- [ ] An error

---

`default` replaces an empty value.
