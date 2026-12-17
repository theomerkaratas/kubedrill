# Fork a chart under a new name

Your team takes over the chart in `/course/sc104/customize/3/hello`.

1. Copy it to `/course/sc104/customize/3/greeter`, leaving the original as it is
2. Name the new chart `greeter`, with chart version `1.0.0` and appVersion `1.27`

<details>
<summary>Hint</summary>

`helm show chart <dir>` prints what Helm reads from `Chart.yaml`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/sc104/customize/3
cp -r hello greeter
sed -i 's/^name: .*/name: greeter/; s/^version: .*/version: 1.0.0/; s/^appVersion: .*/appVersion: "1.27"/' greeter/Chart.yaml
```

</details>
