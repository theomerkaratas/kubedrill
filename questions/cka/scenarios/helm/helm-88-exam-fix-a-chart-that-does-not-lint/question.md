# Fix a chart that does not lint

The chart at `/course/helm-88/chart` does not install. Find the problem, fix it in the chart and install it as Release `gateway-ui` in Namespace `hx-lint`.

<details>
<summary>Hint</summary>

`helm lint` names the file and the line.

</details>

<details>
<summary>Show solution</summary>

```bash
helm lint /course/helm-88/chart || true
sed -i 's/.Values.message | quot }}/.Values.message | quote }}/' /course/helm-88/chart/templates/configmap.yaml
helm install gateway-ui /course/helm-88/chart -n hx-lint
```

</details>
