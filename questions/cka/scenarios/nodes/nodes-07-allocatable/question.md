# How many Pods fit?

Write the **maximum number of Pods** that node `cka-worker` can run (allocatable) into `/course/nd07/pods.txt`.

<details>
<summary>Hint 1</summary>

`kubectl describe node cka-worker`, section Allocatable.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get node cka-worker -o jsonpath='{.status.allocatable.pods}' > /course/nd07/pods.txt
```

The default is 110, set by `maxPods` in the kubelet configuration.

</details>
