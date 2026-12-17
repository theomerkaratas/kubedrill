# Delete the object, keep the kind

Delete the Widget `obsolete` from `crd-43`. The CRD and the Widget `current` must stay.

<details>
<summary>Hint</summary>

`kubectl delete widgets.c43.kubedrill.io ...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n crd-43 delete widgets.c43.kubedrill.io obsolete
```

</details>
