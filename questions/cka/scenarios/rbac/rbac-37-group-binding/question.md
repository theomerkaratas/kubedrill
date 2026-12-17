# Access for a whole team

Members of group `interns` should be able to **view** everything the built-in role `view` allows, but only in Namespace `rbac-37`. Create RoleBinding `interns-view`.

<details>
<summary>Hint</summary>

`--clusterrole=view --group=...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rbac-37 create rolebinding interns-view --clusterrole=view --group=interns
```

</details>
