# Let users add Pod annotations

Make the Deployment of the chart in `/course/sc104/customize/4/hello` accept a map `podAnnotations`:

1. Add `podAnnotations: {}` to `values.yaml`
2. Render its content as the annotations of the **Pod template**
3. When the map is empty, no `annotations:` key may be rendered

<details>
<summary>Hint</summary>

`{{- with .Values.podAnnotations }}`, then `annotations:` and `{{- toYaml . | nindent 8 }}`, then `{{- end }}`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sc104/customize/4/hello
echo 'podAnnotations: {}' >> values.yaml
cat > templates/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: {{ .Release.Name }}-hello
spec:
  replicas: {{ .Values.replicas }}
  selector:
    matchLabels:
      app: {{ .Release.Name }}-hello
  template:
    metadata:
      labels:
        app: {{ .Release.Name }}-hello
      {{- with .Values.podAnnotations }}
      annotations:
        {{- toYaml . | nindent 8 }}
      {{- end }}
    spec:
      containers:
        - name: web
          image: "{{ .Values.image.repository }}:{{ .Values.image.tag }}"
EOF
```

</details>
