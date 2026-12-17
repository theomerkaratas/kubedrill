# Install a chart with production values

Without changing anything inside `/course/sc104/customize/1/hello`:

1. Write a values file `/course/sc104/customize/1/prod.yaml` which sets `replicas` to `3` and `message` to `production`
2. Install the chart with it as release `web` in Namespace `sc104-customize`

<details>
<summary>Hint</summary>

`helm install --help`, look for `--values`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sc104/customize/1
printf 'replicas: 3\nmessage: production\n' > prod.yaml
helm install web ./hello -n sc104-customize -f prod.yaml
```

</details>
