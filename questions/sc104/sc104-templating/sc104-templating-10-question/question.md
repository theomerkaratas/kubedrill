Which function fits to turn a map from the values into YAML with the right indent?

- [x] `{{ toYaml .Values.resources | nindent 12 }}`
- [ ] `{{ .Values.resources | quote | nindent 12 }}`
- [ ] `{{ .Values.resources | indent 12 | toYaml }}`
- [ ] `{{ yaml .Values.resources | nindent 12 }}`

---

`nindent` adds a newline and the indentation.
