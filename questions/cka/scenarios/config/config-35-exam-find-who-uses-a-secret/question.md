# Find who uses a Secret

Secret `db-pass` in Namespace `cx-rotate` will be rotated tonight. Write the names of the **Deployments** that reference it (in any way) to `/course/config-35/users`, one per line, sorted.

<details>
<summary>Hint</summary>

It can be referenced from `env`, `envFrom` or `volumes`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n cx-rotate get deploy -o yaml | less -F >/dev/null
printf 'billing\nexports\n' > /course/config-35/users
```

</details>
