# Read the schema of a type you have never seen

The type `backups` in group `cr04.example.com` has a field `spec.database`. Find the **description** of that field with `kubectl explain`, and save the output to `/course/cr04/explain.txt`.

<details>
<summary>Hint 1</summary>

If the short name is ambiguous, use the full one: `backups.cr04.example.com`.

</details>

<details>
<summary>Hint 2</summary>

`kubectl explain backups.cr04.example.com.spec.database`, or `kubectl explain backups --api-version=cr04.example.com/v1`.

</details>

<details>
<summary>Show solution</summary>

```bash
sleep 5
kubectl explain backups.spec.database --api-version=cr04.example.com/v1 > /course/cr04/explain.txt
```

`kubectl explain` works for built-in types too, and it is allowed in the exam. It is often faster than searching the docs.

</details>
