# Taint a node

Taint `cka-worker` with key `kubedrill.io/team`, value `payments` and effect `PreferNoSchedule`.

<details>
<summary>Hint</summary>

`kubectl taint node`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl taint node cka-worker kubedrill.io/team=payments:PreferNoSchedule
```

</details>
