# An object that won't die

Lease42 `orphan` in `crd-45` was deleted, but it has been `Terminating` ever since: the controller for its finalizer no longer exists. Make it go away.

<details>
<summary>Hint</summary>

Set `metadata.finalizers` to null with a merge patch.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n crd-45 patch lease42s.c45.kubedrill.io orphan --type=merge -p '{"metadata":{"finalizers":null}}'
```

</details>
