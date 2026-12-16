# Make the API reject bad input

The CRD `backups.cr06.example.com` has a field `spec.retentionDays`. Somebody created a Backup with a retention of 0 days, and that must not be possible again.

1. Edit the CRD so that `retentionDays` must be **at least 7**
2. Try to create a Backup with `retentionDays: 1` and confirm it is refused

<details>
<summary>Hint 1</summary>

`kubectl edit crd backups.cr06.example.com`

</details>

<details>
<summary>Hint 2</summary>

Add `minimum: 7` next to `type: integer`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl patch crd backups.cr06.example.com --type=json -p '[{"op":"add","path":"/spec/versions/0/schema/openAPIV3Schema/properties/spec/properties/retentionDays/minimum","value":7}]'
sleep 3
```

Objects that already exist are not deleted. Validation runs when something is written.

</details>
