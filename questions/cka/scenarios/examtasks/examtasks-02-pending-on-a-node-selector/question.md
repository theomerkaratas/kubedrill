# Pod stuck in Pending

Deployment `reports` in Namespace `analytics` has been `Pending` since it was created. Node `cka-worker` has the SSD this application needs.

Make the Pod run on that node.

**Constraints**
- Do **not** modify or recreate Deployment `reports`

<details>
<summary>Hint</summary>

`kubectl describe pod` shows what the scheduler could not match.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl label node cka-worker kubedrill.io/disk=ssd --overwrite
```

</details>
