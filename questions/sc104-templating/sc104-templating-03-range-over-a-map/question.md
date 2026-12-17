# Turn a map of values into ConfigMap keys

In the chart in `/course/sc104/templating/3/hello`, every entry of a new map value called `settings` must appear as a key in the existing ConfigMap, next to `message`.

Add `settings` to `values.yaml` with one entry, `color: blue`. Values such as `true` must render as strings.

<details>
<summary>Hint</summary>

Inside `range`, `.` changes. You only need `$key` and `$value` here.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sc104/templating/3/hello
printf 'settings:\n  color: blue\n' >> values.yaml
cat >> templates/configmap.yaml <<'EOF'
  {{- range $key, $value := .Values.settings }}
  {{ $key }}: {{ $value | quote }}
  {{- end }}
EOF
```

</details>
