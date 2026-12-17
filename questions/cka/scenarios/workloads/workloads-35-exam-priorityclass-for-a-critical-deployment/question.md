# PriorityClass for a critical Deployment

Create a PriorityClass `wx-payments` whose value is exactly **one less than** the value of the existing PriorityClass `wx-platform`. Then make Deployment `payments` in Namespace `wx-pay` use it.

<details>
<summary>Hint</summary>

`kubectl get priorityclass`, then `kubectl create priorityclass`.

</details>

<details>
<summary>Show solution</summary>

```bash
v=$(kubectl get priorityclass wx-platform -o jsonpath='{.value}')
kubectl create priorityclass wx-payments --value=$((v-1))
kubectl -n wx-pay patch deploy payments -p '{"spec":{"template":{"spec":{"priorityClassName":"wx-payments"}}}}'
```

</details>
