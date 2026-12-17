# From ClusterIP to NodePort

Change Service `shop` in `services-37` to type `NodePort`, without recreating it.

<details>
<summary>Hint</summary>

`kubectl patch` or `kubectl edit`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n services-37 patch svc shop -p '{"spec":{"type":"NodePort"}}'
```

</details>
