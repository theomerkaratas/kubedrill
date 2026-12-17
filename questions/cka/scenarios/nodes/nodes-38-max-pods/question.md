# How many Pods fit?

Write the maximum number of Pods that `cka-worker` can run to `/course/nodes/38/max.txt`.

<details>
<summary>Hint</summary>

`kubectl describe node`, Allocatable.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get node cka-worker -o jsonpath='{.status.allocatable.pods}' > /course/nodes/38/max.txt
```

</details>
