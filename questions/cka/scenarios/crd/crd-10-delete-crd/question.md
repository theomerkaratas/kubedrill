# What deleting a CRD takes with it

The `Backup` type (group `cr10.example.com`) is being retired.

1. Save all Backup objects of Namespace `cr10` as YAML to `/course/cr10/backups.yaml`
2. Delete the CRD

<details>
<summary>Hint 1</summary>

`kubectl -n cr10 get backups.cr10.example.com -o yaml`

</details>

<details>
<summary>Hint 2</summary>

Only then: `kubectl delete crd ...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n cr10 get backups.cr10.example.com -o yaml > /course/cr10/backups.yaml
kubectl delete crd backups.cr10.example.com
```

You never deleted the Backup objects yourself. They went with the type, without asking.

</details>
