# Switching a resource on and off

The chart in `/course/h46/chart` always creates a Service. Make that optional.

1. Add a value `service.enabled` to `values.yaml`, default `true`
2. Change `templates/service.yaml` so the Service is only rendered when `service.enabled` is true
3. Compare `helm template` with `--set service.enabled=true` and `=false`
4. Install the chart as release `quiet` in Namespace `h46` **with the Service switched off**

<details>
<summary>Hint 1</summary>

One line above the Service and one line below it.

</details>

<details>
<summary>Hint 2</summary>

`{{- if .Values.service.enabled }}` ... `{{- end }}`, and in values.yaml:

`service:` / `  enabled: true`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/h46/chart
printf 'service:\n  enabled: true\n' >> values.yaml
sed -i '1i {{- if .Values.service.enabled }}' templates/service.yaml
echo '{{- end }}' >> templates/service.yaml

helm template quiet . --set service.enabled=true
helm template quiet . --set service.enabled=false

helm install quiet . -n h46 --set service.enabled=false
```

With `false`, the rendered output simply has no `kind: Service` in it. When a chart "doesn't create" something you expected, look for an `if` like this and the value it checks.

</details>
