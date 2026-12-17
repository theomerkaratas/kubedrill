A template that renders to nothing produces no object. Wrapping a whole file in `{{- if .Values.flag }}` ... `{{- end }}` is the usual way to make a resource optional.
