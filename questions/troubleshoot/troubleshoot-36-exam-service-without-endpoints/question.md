# Service without endpoints

Deployment `store` in Namespace `tx-store` is healthy, but Service `store` doesn't answer. Find the reason and fix it.

<details>
<summary>Hint</summary>

`kubectl get endpointslices`, then compare selector and Pod labels.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n tx-store patch svc store -p '{"spec":{"selector":{"app":"store"}}}'
```

</details>
