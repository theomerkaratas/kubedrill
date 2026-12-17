# Scale a StatefulSet

There are 3 Pods named `ledger-*` in Namespace `project-orion`. The team wants to save resources: scale them down to **1**.

<details>
<summary>Hint</summary>

Find out what manages the Pods before you delete anything.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n project-orion scale statefulset ledger --replicas=1
```

</details>
