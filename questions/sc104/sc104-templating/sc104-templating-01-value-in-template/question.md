# Make the Service port configurable

The chart in `/course/sc104/templating/1/hello` has the Service port hardcoded to `80`.

1. Add `service.port` to the chart's values, with a default of `8080`
2. Make the Service use that value as its port

<details>
<summary>Hint</summary>

Add a `service:` map to `values.yaml`, then edit `templates/service.yaml`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sc104/templating/1/hello
printf 'service:\n  port: 8080\n' >> values.yaml
sed -i 's/port: 80/port: {{ .Values.service.port }}/' templates/service.yaml
helm template web .
```

</details>
