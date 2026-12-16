# The chart that does not lint

The chart in `/course/hx52/chart` cannot be installed. Find the mistake with `helm lint`, fix it, and install the chart as release `fixed` in Namespace `hx52`.

<details>
<summary>Hint 1</summary>

Read the error for the file name, then open that file.

</details>

<details>
<summary>Show solution</summary>

```bash
helm lint /course/hx52/chart || true
sed -i '/^broken/d' /course/hx52/chart/values.yaml
helm install fixed /course/hx52/chart -n hx52
```

`values.yaml` had a line that was not valid YAML.

</details>
