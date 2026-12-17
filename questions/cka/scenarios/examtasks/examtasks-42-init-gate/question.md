# Waiting for a Service

Pod `app` in Namespace `examtasks-42` never leaves `Init:0/1`. Do not change or recreate the Pod: provide what it is waiting for.

<details>
<summary>Hint</summary>

`kubectl logs app -c wait`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n examtasks-42 create service clusterip backend --tcp=80:80
kubectl -n examtasks-42 wait --for=condition=Ready pod/app --timeout=180s
```

</details>
