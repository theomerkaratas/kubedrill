# Is the node healthy?

Write the status of the `Ready` condition of node `cka-worker` (one word) to `/course/monitoring/44/ready.txt`.

<details>
<summary>Hint</summary>

jsonpath with a filter: `?(@.type=="Ready")`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get node cka-worker -o jsonpath='{.status.conditions[?(@.type=="Ready")].status}' > /course/monitoring/44/ready.txt
```

</details>
