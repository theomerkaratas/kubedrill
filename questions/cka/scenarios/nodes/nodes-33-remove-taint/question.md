# Lift a taint

Maintenance is over. Remove the taint `kubedrill.io/maint-33` from `cka-worker`.

<details>
<summary>Hint</summary>

`kubectl taint node ... key-`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl taint node cka-worker kubedrill.io/maint-33-
```

</details>
