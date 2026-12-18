How do you render a list of strings from `.Values.hosts` as one item per line?

- [x] `{{- range .Values.hosts }}` ... `{{- end }}`, with `{{ . | quote }}`
- [ ] `{{ for host in .Values.hosts }}` ... `{{ endfor }}`, with `{{ host }}`
- [ ] `{{ each .Values.hosts }}` ... `{{ end }}`, with `{{ . }}` inside
- [ ] `{{ .Values.hosts.range }}` ... `{{ end }}`, with `{{ . }}` inside

---

`range` sets the dot to each item.
