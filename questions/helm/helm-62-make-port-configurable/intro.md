Turning a fixed value into a setting takes two edits:

```text
values.yaml   port: 80
template      port: {{ .Values.port }}
```
