Which function fits to turn a map from the values into YAML with the right indent?

- [x] `{{ toYaml .Values.resources | nindent 12 }}`
- [ ] `{{ .Values.resources | json }}`
- [ ] `{{ .Values.resources | indent }}`
- [ ] `{{ yaml .Values.resources }}`

---

`nindent` adds a newline and the indentation.
