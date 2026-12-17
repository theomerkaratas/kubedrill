# Only these values

CRD `reports.cr11.example.com` has a field `spec.format`. Change the CRD so that only `pdf` and `csv` are accepted.

<details>
<summary>Hint 1</summary>

Add `enum` next to `type`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl patch crd reports.cr11.example.com --type=json -p '[{"op":"add","path":"/spec/versions/0/schema/openAPIV3Schema/properties/spec/properties/format/enum","value":["pdf","csv"]}]'
sleep 3
```

The error message the API server gives for a wrong value lists the allowed ones.

</details>
