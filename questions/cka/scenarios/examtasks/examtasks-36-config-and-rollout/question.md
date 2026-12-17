# Config change, then a rollout

Deployment `greeter` in Namespace `examtasks-36` reads `GREETING` from ConfigMap `greeter-conf`. Change the value to `bonjour` and make sure the **running** Pod uses it.

<details>
<summary>Hint</summary>

Edit the ConfigMap, then `kubectl rollout restart`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n examtasks-36 patch configmap greeter-conf -p '{"data":{"GREETING":"bonjour"}}'
kubectl -n examtasks-36 rollout restart deployment greeter
kubectl -n examtasks-36 rollout status deployment greeter --timeout=180s
```

</details>
