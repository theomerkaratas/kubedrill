# Add a resource to a chart

Release `app` is installed in Namespace `hz69` from the chart in `/course/hz69/chart`. Add a ServiceAccount to the chart. It must be named `<release name>-runner`, so `app-runner` here. Then upgrade the release so that it exists.

<details>
<summary>Hint 1</summary>

Create `templates/serviceaccount.yaml`, then `helm upgrade`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /course/hz69/chart/templates/serviceaccount.yaml <<'EOF'
apiVersion: v1
kind: ServiceAccount
metadata:
  name: {{ .Release.Name }}-runner
EOF
helm upgrade app /course/hz69/chart -n hz69
```

Because Helm created it, `helm uninstall` will remove it too.

</details>
