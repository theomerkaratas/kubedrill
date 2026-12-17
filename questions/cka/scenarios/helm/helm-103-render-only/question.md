# Render without installing

Render the chart in `/course/helm/103/chart` as release name `preview` for Namespace `helm-103` into `/course/helm/103/rendered.yaml`. **Nothing** may be installed.

<details>
<summary>Hint</summary>

`helm template <name> <chart> -n <ns>`

</details>

<details>
<summary>Show solution</summary>

```bash
helm template preview /course/helm/103/chart -n helm-103 > /course/helm/103/rendered.yaml
```

</details>
