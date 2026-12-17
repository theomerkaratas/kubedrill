# Field documentation

Write the documentation of the field `spec.retentionDays` of the custom kind `Archive` to `/course/crd-29/field`, as `kubectl explain` prints it.

<details>
<summary>Hint</summary>

`kubectl explain` works for custom resources too.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl explain archives.spec.retentionDays > /course/crd-29/field
```

</details>
