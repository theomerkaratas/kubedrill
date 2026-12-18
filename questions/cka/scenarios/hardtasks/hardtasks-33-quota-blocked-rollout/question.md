# Only some replicas are created

Namespace `hardtasks-33` has a ResourceQuota you must not change. Deployment `batch` should run `4` replicas but only some of them are created. Get all four running by changing the Deployment only.

<details>
<summary>Hint</summary>

Divide the quota by the number of replicas.

</details>

<details>
<summary>Show solution</summary>

```bash
n="kubectl -n hardtasks-33"
$n set resources deployment batch --requests=cpu=50m,memory=64Mi --limits=cpu=50m,memory=64Mi
$n rollout status deployment batch --timeout=180s
```

</details>
