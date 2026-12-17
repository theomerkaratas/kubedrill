# Add a chart dependency switch

The chart at `/course/helm-94/chart` should be able to run without its Service. Wrap the Service template in a condition on a new value `service.enabled` (default `true`), and install the chart as Release `worker` in Namespace `hx-opt` with the Service disabled.

<details>
<summary>Hint</summary>

`{{- if .Values.service.enabled }}` ... `{{- end }}`

</details>

<details>
<summary>Show solution</summary>

```bash
printf 'service:\n  enabled: true\n' >> /course/helm-94/chart/values.yaml
f=/course/helm-94/chart/templates/service.yaml
{ echo '{{- if .Values.service.enabled }}'; cat $f; echo '{{- end }}'; } > /tmp/svc && mv /tmp/svc $f
helm install worker /course/helm-94/chart -n hx-opt --set service.enabled=false
```

</details>
