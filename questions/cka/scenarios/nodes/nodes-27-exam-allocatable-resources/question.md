# Allocatable resources

Write how many **Pods** node `cka-worker` can run at most (its allocatable Pod count) to `/course/nodes-27/pods`.

<details>
<summary>Hint</summary>

`.status.allocatable`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get node cka-worker -o jsonpath='{.status.allocatable.pods}' > /course/nodes-27/pods
```

</details>
