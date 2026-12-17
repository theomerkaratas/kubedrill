# Package a chart with a new version

The chart at `/course/helm-87/chart` is ready to be published. Change its version to `1.4.0` and package it into the directory `/course/helm-87/dist`.

<details>
<summary>Hint</summary>

The version is in `Chart.yaml`. `helm package -d`.

</details>

<details>
<summary>Show solution</summary>

```bash
sed -i 's/^version:.*/version: 1.4.0/' /course/helm-87/chart/Chart.yaml
helm package /course/helm-87/chart -d /course/helm-87/dist
```

</details>
