# Freeze a ConfigMap

ConfigMap `release-info` in `config-41` must never change again. Make sure Kubernetes enforces that.

<details>
<summary>Hint</summary>

A top-level field: `immutable`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n config-41 patch configmap release-info -p '{"immutable":true}'
```

</details>
