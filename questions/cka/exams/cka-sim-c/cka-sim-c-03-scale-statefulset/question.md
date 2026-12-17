# Scale a StatefulSet

There are 3 Pods named `search-*` in Namespace `project-delta`. The team wants to save resources: scale them down to **2**.

<details>
<summary>Hint</summary>

Find out what manages the Pods before you delete anything.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n project-delta scale statefulset search --replicas=2
```

</details>
