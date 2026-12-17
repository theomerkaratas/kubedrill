# Show useful columns

`kubectl -n cr08 get backups.cr08.example.com` doesn't tell you which database a Backup is for. Add a printer column `Database`, showing `.spec.database`, to the CRD.

<details>
<summary>Hint 1</summary>

`kubectl edit crd backups.cr08.example.com`

</details>

<details>
<summary>Hint 2</summary>

`additionalPrinterColumns` belongs to the version, next to `schema`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl patch crd backups.cr08.example.com --type=json -p '[{"op":"add","path":"/spec/versions/0/additionalPrinterColumns","value":[{"name":"Database","type":"string","jsonPath":".spec.database"}]}]'
sleep 3
```

This changes nothing about the objects, only how the API server renders them as a table.

</details>
