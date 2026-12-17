# Share labels with a named template

In the chart in `/course/sc104/templating/4/hello`, the ConfigMap and the Service should carry the same two labels:

- `team: platform`
- `release: <release name>`

Define them **once**, as a named template `hello.labels` in `templates/_helpers.tpl`, and include it under `metadata.labels` of both `configmap.yaml` and `service.yaml`.

<details>
<summary>Hint</summary>

`labels:` followed by `{{- include "hello.labels" . | nindent 4 }}`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sc104/templating/4/hello
cat > templates/_helpers.tpl <<'EOF'
{{- define "hello.labels" -}}
team: platform
release: {{ .Release.Name }}
{{- end -}}
EOF
cat > templates/configmap.yaml <<'EOF'
apiVersion: v1
kind: ConfigMap
metadata:
  name: {{ .Release.Name }}-hello
  labels:
    {{- include "hello.labels" . | nindent 4 }}
data:
  message: {{ .Values.message | quote }}
EOF
cat > templates/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: {{ .Release.Name }}-hello
  labels:
    {{- include "hello.labels" . | nindent 4 }}
spec:
  selector:
    app: {{ .Release.Name }}-hello
  ports:
    - port: 80
EOF
```

</details>
