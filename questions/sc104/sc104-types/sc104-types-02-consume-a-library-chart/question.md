# Use a library chart

`/course/sc104/types/2/common` is a library chart which defines `common.labels`.

Make `/course/sc104/types/2/hello` depend on it, and add the labels from `common.labels` to the `metadata.labels` of the chart's ConfigMap.

<details>
<summary>Hint</summary>

`{{- include "common.labels" . | nindent 4 }}`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sc104/types/2/hello
cat >> Chart.yaml <<'EOF'
dependencies:
  - name: common
    version: 0.1.0
    repository: file://../common
EOF
helm dependency update .
sed -i '/name: {{ .Release.Name }}-hello/a\  labels:\n    {{- include "common.labels" . | nindent 4 }}' templates/configmap.yaml
```

</details>
