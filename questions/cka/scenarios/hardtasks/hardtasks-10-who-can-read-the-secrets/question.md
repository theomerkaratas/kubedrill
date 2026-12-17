# Find and remove an excessive permission

One of the ServiceAccounts in Namespace `hard-audit` can read Secrets, and it should not.

1. Write the name of that ServiceAccount into `/course/hard/10/offender`
2. Take the permission away. All other permissions of all ServiceAccounts must stay as they are

**Constraints**
- Do **not** modify or delete any Role
- Do **not** delete any ServiceAccount

<details>
<summary>Hint</summary>

List the RoleBindings with `-o wide`, then read the Roles they point to. Names can lie.

</details>

<details>
<summary>Show solution</summary>

```bash
echo exporter > /course/hard/10/offender
kubectl -n hard-audit delete rolebinding exporter-metrics
```

</details>
