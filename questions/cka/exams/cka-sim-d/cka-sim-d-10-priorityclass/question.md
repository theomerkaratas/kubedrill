# Give a workload priority

A PriorityClass `d-business` already exists. Payments must be scheduled right after business workloads and before everything else.

1. Create PriorityClass `d-payments` with a value exactly **one lower** than `d-business`. It must not be the global default
2. Make Deployment `ledger` in Namespace `d-finance` use it, and let the rollout finish

<details>
<summary>Hint</summary>

`kubectl create priorityclass`, then `spec.template.spec.priorityClassName`.

</details>

<details>
<summary>Show solution</summary>

```bash
v=$(kubectl get priorityclass d-business -o jsonpath='{.value}')
kubectl create priorityclass d-payments --value=$((v - 1))
kubectl -n d-finance patch deployment ledger -p '{"spec":{"template":{"spec":{"priorityClassName":"d-payments"}}}}'
kubectl -n d-finance rollout status deployment ledger --timeout=120s
```

</details>
