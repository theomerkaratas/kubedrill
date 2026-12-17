# Add a value to a chart

In the chart at `/course/helm-93/chart`, the Service port is hard-coded to `80`. Make it configurable as `service.port`, with default `80` in `values.yaml`. Then install the chart as Release `catalog` in Namespace `hx-param` with port `8080`.

<details>
<summary>Hint</summary>

Use `{{ .Values.service.port }}` in the template.

</details>

<details>
<summary>Show solution</summary>

```bash
printf 'service:\n  port: 80\n' >> /course/helm-93/chart/values.yaml
sed -i 's/port: 80/port: {{ .Values.service.port }}/' /course/helm-93/chart/templates/service.yaml
helm install catalog /course/helm-93/chart -n hx-param --set service.port=8080
```

</details>
