# A token for ten minutes

Create a token for ServiceAccount `probe` in `rbac-43` which is valid for `10` minutes and save it to `/course/rbac/43/token`.

<details>
<summary>Hint</summary>

`--duration`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rbac-43 create token probe --duration=10m > /course/rbac/43/token
```

</details>
