# Make the port configurable

A small chart is in `/course/hz62/chart`. The Service port is hardcoded to 80. Make it come from a value called `port` with default `80`, then install release `app` in Namespace `hz62` with port `8080`.

<details>
<summary>Hint 1</summary>

Edit `templates/service.yaml` and `values.yaml`.

</details>

<details>
<summary>Show solution</summary>

```bash
echo 'port: 80' >> /course/hz62/chart/values.yaml
sed -i 's/port: 80/port: {{ .Values.port }}/' /course/hz62/chart/templates/service.yaml
helm install app /course/hz62/chart -n hz62 --set port=8080
```

You can verify both cases without a cluster: `helm template` with and without `--set port=...`.

</details>
