# Give an optional value a fallback

The chart in `/course/sc104/templating/6/hello` has a template `templates/info.yaml` that prints `.Values.owner`. The value is not in `values.yaml`, so the field renders empty.

Change the template so that it renders `owner: "unknown"` when `owner` is not set, and `owner: "ann"` for `--set owner=ann`. Do not add `owner` to `values.yaml`.

<details>
<summary>Hint</summary>

`{{ .Values.owner | default "unknown" | quote }}`

</details>

<details>
<summary>Show solution</summary>

```bash
sed -i 's/^  owner: .*/  owner: {{ .Values.owner | default "unknown" | quote }}/' /course/sc104/templating/6/hello/templates/info.yaml
helm template demo /course/sc104/templating/6/hello | grep owner
helm template demo /course/sc104/templating/6/hello --set owner=ann | grep owner
```

</details>
