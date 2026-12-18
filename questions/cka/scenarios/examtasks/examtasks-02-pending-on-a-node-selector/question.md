# Pod stuck in Pending

Deployment `reports` in Namespace `analytics` has been `Pending` since it was created. The Pod is supposed to run on node `cka-worker`.

Get it running there.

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
