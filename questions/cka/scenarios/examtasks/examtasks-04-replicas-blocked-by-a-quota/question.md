# Only some replicas come up

Deployment `gateway` in Namespace `payments-eu` should run 4 replicas, but only some of them exist. The application is known to work fine with `48Mi` of memory per Pod.

Get all 4 replicas running.

**Constraints**
- Do **not** modify or delete the ResourceQuota
- Keep `replicas: 4`

<details>
<summary>Hint</summary>

`kubectl describe rs` and `kubectl describe quota`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n payments-eu set resources deploy gateway --requests=memory=48Mi --limits=memory=48Mi
```

</details>
