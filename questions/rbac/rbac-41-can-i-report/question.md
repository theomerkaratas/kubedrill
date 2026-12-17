# What can this account do?

Save the list of everything ServiceAccount `mystery` may do in Namespace `rbac-41` to `/course/rbac/41/perms.txt`.

<details>
<summary>Hint</summary>

`kubectl auth can-i --list --as=...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl auth can-i --list -n rbac-41 --as=system:serviceaccount:rbac-41:mystery > /course/rbac/41/perms.txt
```

</details>
