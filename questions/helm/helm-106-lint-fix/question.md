# A chart that does not lint

The chart in `/course/helm/106/chart` is missing its version number and cannot be installed. Give it version `0.2.0` and install it as `fixed` in Namespace `helm-106`.

<details>
<summary>Hint</summary>

`version:` is a required field of Chart.yaml.

</details>

<details>
<summary>Show solution</summary>

```bash
echo "version: 0.2.0" >> /course/helm/106/chart/Chart.yaml
helm install fixed /course/helm/106/chart -n helm-106
```

</details>
