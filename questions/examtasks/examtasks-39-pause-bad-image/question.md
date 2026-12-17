# Roll back and annotate

The last update of Deployment `shop` in Namespace `examtasks-39` never became ready. Return it to the working version, then scale it to `3` replicas.

<details>
<summary>Hint</summary>

`kubectl rollout history` and `kubectl rollout undo`.

</details>

<details>
<summary>Show solution</summary>

```bash
n="kubectl -n examtasks-39"
$n rollout undo deployment shop
$n scale deployment shop --replicas=3
$n rollout status deployment shop --timeout=180s
```

</details>
