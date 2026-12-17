# What was changed here?

Somebody installed release `legacy` in Namespace `helm-102`. Save the values **they supplied** (not the chart defaults) as YAML to `/course/helm/102/values.yaml`.

<details>
<summary>Hint</summary>

`helm get values -o yaml`

</details>

<details>
<summary>Show solution</summary>

```bash
helm get values legacy -n helm-102 -o yaml > /course/helm/102/values.yaml
```

</details>
