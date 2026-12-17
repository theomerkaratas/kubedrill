# Package a new chart version

Release a new version of the chart in `/course/sc104/publish/1/hello`:

1. Set the chart version to `0.2.0` and the appVersion to `1.1`
2. Package it into the directory `/course/sc104/publish/1/dist`

<details>
<summary>Hint</summary>

`helm package --help`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sc104/publish/1
sed -i 's/^version: .*/version: 0.2.0/; s/^appVersion: .*/appVersion: "1.1"/' hello/Chart.yaml
helm package hello -d dist
```

</details>
