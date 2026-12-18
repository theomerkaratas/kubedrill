You want a ServiceAccount to be created only if `serviceAccount.create` is true. What do you write at the top of its template?

- [ ] `{{ when .Values.serviceAccount.create }}` and `{{ end }}` at the end
- [ ] `{{ unless false }}` and `{{ end }}` at the end of the file
- [ ] A `condition:` line in `Chart.yaml` for the template file
- [x] `{{- if .Values.serviceAccount.create }}` and `{{- end }}` at the end

---

An empty rendered file isn't installed.
