# Scale a StatefulSet

There are 4 Pods named `queue-*` in Namespace `project-comet`. The team wants to save resources: scale them down to **2**.

<details>
<summary>Hint</summary>

Find out what manages the Pods before you delete anything.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n project-comet scale statefulset queue --replicas=2
```

</details>
