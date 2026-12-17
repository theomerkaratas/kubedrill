# Namespaced resource types

Write the names of all **namespaced** resource types of this cluster that support the verb `list` to `/course/api-26/resources`, in the format of `kubectl api-resources -o name`.

<details>
<summary>Hint</summary>

`kubectl api-resources --help`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl api-resources --namespaced --verbs=list -o name > /course/api-26/resources
```

</details>
