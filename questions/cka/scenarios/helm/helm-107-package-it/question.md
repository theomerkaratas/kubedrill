# Package a chart

Package the chart from `/course/helm/107/chart` as version `2.5.1` into the directory `/course/helm/107/out`. Don't edit Chart.yaml.

<details>
<summary>Hint</summary>

`helm package --help`: `--version` and `-d`

</details>

<details>
<summary>Show solution</summary>

```bash
helm package /course/helm/107/chart --version 2.5.1 -d /course/helm/107/out
```

</details>
