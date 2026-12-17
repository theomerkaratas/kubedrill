# Render a ServiceAccount only on request

Extend the chart in `/course/sc104/templating/2/hello`:

1. Add a ServiceAccount template named `<release name>-hello`
2. It must be rendered only when `serviceAccount.create` is `true`
3. The default must be `false`

<details>
<summary>Hint</summary>

Create `templates/serviceaccount.yaml` and wrap all of it in an `if`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sc104/templating/2/hello
printf 'serviceAccount:\n  create: false\n' >> values.yaml
cat > templates/serviceaccount.yaml <<'EOF'
{{- if .Values.serviceAccount.create }}
apiVersion: v1
kind: ServiceAccount
metadata:
  name: {{ .Release.Name }}-hello
{{- end }}
EOF
```

</details>
