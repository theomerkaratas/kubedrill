# Ship a new version of an internal chart

Release `notifier` in Namespace `alerts` was installed from the internal chart in `/course/14/notifier`. It needs a second replica, and company policy says that upgrades are only done from versioned chart packages.

1. Change the chart so that it runs `2` replicas by default
2. Bump the **chart version** from `1.3.0` to `1.4.0`
3. Package the chart into the directory `/course/14/dist`
4. Upgrade the Release using the package

<details>
<summary>Hint 1</summary>

There are two different files to edit in the chart: one holds its version, the other its defaults.

</details>

<details>
<summary>Hint 2</summary>

Edit `Chart.yaml` and `values.yaml`, then `helm package <dir> -d <output dir>`. `helm upgrade` accepts a `.tgz` as the chart.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/14
sed -i 's/^version: .*/version: 1.4.0/' notifier/Chart.yaml
sed -i 's/^replicaCount: .*/replicaCount: 2/' notifier/values.yaml

mkdir -p dist
helm lint ./notifier
helm package ./notifier -d dist

helm upgrade notifier dist/notifier-1.4.0.tgz -n alerts
helm list -n alerts
kubectl -n alerts get deploy
```

`version` is the version of the chart. `appVersion` is the version of the application inside it, and Helm does not use it to name the package.

</details>
