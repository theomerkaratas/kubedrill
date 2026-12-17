# Required field

Custom kind `Zone` can be created without `spec.domain`, which crashes its operator. Change the CRD so that `spec.domain` is **required**.

<details>
<summary>Hint</summary>

`required` is a list next to `properties`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl patch crd zones.lab.kubedrill.io --type=json -p '[{"op":"add","path":"/spec/versions/0/schema/openAPIV3Schema/properties/spec/required","value":["domain"]}]'
```

</details>
