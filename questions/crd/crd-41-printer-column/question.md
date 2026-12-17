# A useful kubectl get

Make `kubectl get` show a column `Owner` with the value of `.spec.owner` for objects of CRD `apps.c41.kubedrill.io`.

<details>
<summary>Hint</summary>

`spec.versions[].additionalPrinterColumns` with name, type and jsonPath.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl patch crd apps.c41.kubedrill.io --type=json -p '[{"op":"add","path":"/spec/versions/0/additionalPrinterColumns","value":[{"name":"Owner","type":"string","jsonPath":".spec.owner"}]}]'
```

</details>
