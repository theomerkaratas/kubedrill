# This field is mandatory

Change CRD `reports.cr12.example.com` so that a Report **without** `spec.format` is refused.

<details>
<summary>Hint 1</summary>

`required` is a list, next to `properties`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl patch crd reports.cr12.example.com --type=json -p '[{"op":"add","path":"/spec/versions/0/schema/openAPIV3Schema/properties/spec/required","value":["format"]}]'
sleep 3
```

It goes on `spec`, one level above the field it is about. That is the part people get wrong.

</details>
