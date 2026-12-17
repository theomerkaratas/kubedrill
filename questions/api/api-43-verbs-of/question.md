# What can you do with it?

Save the `kubectl api-resources` output **including verbs** for the `batch` API group to `/course/api/43/batch.txt`.

<details>
<summary>Hint</summary>

`kubectl api-resources --api-group=batch -o wide`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl api-resources --api-group=batch -o wide > /course/api/43/batch.txt
```

</details>
