# Find all custom resources

There are some `Backup` objects (group `cr05.example.com`) in Namespace `cr05`. Find the one whose `spec.database` is `payroll`, and write its **name** into `/course/cr05/name.txt`.

<details>
<summary>Hint 1</summary>

`kubectl -n cr05 get backups.cr05.example.com`

</details>

<details>
<summary>Hint 2</summary>

Add `-o yaml`, or use `-o custom-columns=NAME:.metadata.name,DB:.spec.database`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n cr05 get backups.cr05.example.com -o custom-columns=NAME:.metadata.name,DB:.spec.database
echo friday > /course/cr05/name.txt
```

`custom-columns` is very handy for custom types, which often print nothing useful by default.

</details>
