# Save the user-supplied values

Write the **user-supplied** values of Release `billing` in Namespace `hx-audit` as YAML to `/course/helm-85/values.yaml`. Then write the number of its current revision to `/course/helm-85/revision`.

<details>
<summary>Hint</summary>

`helm get --help` and `helm history`.

</details>

<details>
<summary>Show solution</summary>

```bash
helm get values billing -n hx-audit -o yaml > /course/helm-85/values.yaml
helm history billing -n hx-audit --max 1 | awk 'END{print $1}' > /course/helm-85/revision
```

</details>
