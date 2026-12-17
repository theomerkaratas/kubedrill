# Add validation to a CRD

Custom kind `Pool` has an integer field `spec.size`, which currently accepts any number. Change the CRD so that the API server rejects values below `1` and above `10`.

<details>
<summary>Hint</summary>

OpenAPI schemas know `minimum` and `maximum`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl patch crd pools.lab.kubedrill.io --type=json -p '[{"op":"add","path":"/spec/versions/0/schema/openAPIV3Schema/properties/spec/properties/size/minimum","value":1},{"op":"add","path":"/spec/versions/0/schema/openAPIV3Schema/properties/spec/properties/size/maximum","value":10}]'
```

</details>
