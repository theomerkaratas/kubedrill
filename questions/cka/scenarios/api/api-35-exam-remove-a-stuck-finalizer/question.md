# A ConfigMap that will not go away

ConfigMap `old-lock` in Namespace `px-stuck` was deleted yesterday, but it still exists. Get the object removed.

<details>
<summary>Hint</summary>

Look at `metadata.finalizers`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n px-stuck patch configmap old-lock --type=merge -p '{"metadata":{"finalizers":null}}'
```

</details>
