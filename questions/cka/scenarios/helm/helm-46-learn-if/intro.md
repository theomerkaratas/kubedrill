Many charts have values like `ingress.enabled: false`. There is no magic behind them, just an `if` around a whole file:

```text
{{- if .Values.service.enabled }}
apiVersion: v1
kind: Service
...
{{- end }}
```

If the value is true, the YAML is rendered. If it is false, the file renders to nothing, and Helm creates nothing.

The `-` in `{{-` only removes the empty line that the tag would otherwise leave behind.
