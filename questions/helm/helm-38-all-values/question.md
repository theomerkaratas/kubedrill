# Two kinds of values

A support ticket asks for the configuration of Release `scheduler` in Namespace `team-ibex`, in two forms.

1. Save **all** values of the Release, including the defaults of the chart, as YAML to `/course/38/all.yaml`
2. Save **only the values that somebody set**, as JSON to `/course/38/user.json`

<details>
<summary>Hint 1</summary>

It is the same command twice, with a different flag and a different output format.

</details>

<details>
<summary>Hint 2</summary>

`helm get values ... --all -o yaml` and `helm get values ... -o json`

</details>

<details>
<summary>Show solution</summary>

```bash
helm get values scheduler -n team-ibex --all -o yaml > /course/38/all.yaml
helm get values scheduler -n team-ibex -o json > /course/38/user.json

cat /course/38/all.yaml
cat /course/38/user.json
```

Without `--all` (short: `-a`) you only get the user-supplied values. `-o` can be `table`, `json` or `yaml`.

</details>
