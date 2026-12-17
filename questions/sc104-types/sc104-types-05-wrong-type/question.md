# A chart that refuses to install

A colleague cannot render or install their chart in `/course/sc104/types/5/hello`, although it contains an ordinary Deployment and Service. Find the reason and fix the chart.

<details>
<summary>Hint</summary>

Read `Chart.yaml`.

</details>

<details>
<summary>Show solution</summary>

```bash
f=/course/sc104/types/5/hello/Chart.yaml
t=$(cat $f)
printf '%s\n' "${t/type: library/type: application}" > $f
```

</details>
