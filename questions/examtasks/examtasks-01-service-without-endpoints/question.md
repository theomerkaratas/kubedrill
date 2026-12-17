# Service has no endpoints

The `checkout` application in Namespace `shop-checkout` is running, but clients get nothing from Service `checkout`.

Find the cause and fix it.

**Constraints**
- Do **not** modify, restart or recreate Deployment `checkout`
- Do **not** create a new Service

<details>
<summary>Hint</summary>

`kubectl get endpointslices`, then `kubectl get pods --show-labels`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n shop-checkout patch svc checkout -p '{"spec":{"selector":{"app":"checkout"}}}'
```

</details>
