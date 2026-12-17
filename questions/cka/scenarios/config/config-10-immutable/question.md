# Freeze a ConfigMap

ConfigMap `settings` exists in Namespace `cf10`.

1. Make it immutable
2. Try to change `COLOR` to `red` and read the error

<details>
<summary>Hint 1</summary>

`immutable` is a top-level field, next to `data`.

</details>

<details>
<summary>Hint 2</summary>

`kubectl -n cf10 patch configmap settings -p '{"immutable":true}'`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n cf10 patch configmap settings -p '{"immutable":true}'
kubectl -n cf10 patch configmap settings -p '{"data":{"COLOR":"red"}}' || echo "refused, as expected"
```

The API server refuses the second patch. That is the feature.

</details>
