# Select by field

Write the names of the Pods in Namespace `px-phase` whose phase is **not** `Running` to `/course/api-33/pods`, as printed by `-o name`.

<details>
<summary>Hint</summary>

`--field-selector status.phase!=...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n px-phase get pods --field-selector status.phase!=Running -o name > /course/api-33/pods
```

</details>
