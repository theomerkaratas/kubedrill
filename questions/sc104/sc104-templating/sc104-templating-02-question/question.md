How do you render a list of strings from `.Values.hosts` as one item per line?

- [x] `{{- range .Values.hosts }}` ... `{{- end }}`, with `{{ . | quote }}` inside
- [ ] `{{ for .Values.hosts }}`
- [ ] `{{ each .Values.hosts }}`
- [ ] `{{ .Values.hosts.range }}`

---

`range` sets the dot to each item.
