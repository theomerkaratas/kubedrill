# Your own table

Save a table of the Pods in `monitoring-45` with exactly two columns, `NAME` and `IMAGE` (first container), to `/course/monitoring/45/images.txt`.

<details>
<summary>Hint</summary>

`-o custom-columns=NAME:.metadata.name,IMAGE:.spec.containers[0].image`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n monitoring-45 get pods -o custom-columns='NAME:.metadata.name,IMAGE:.spec.containers[0].image' > /course/monitoring/45/images.txt
```

</details>
