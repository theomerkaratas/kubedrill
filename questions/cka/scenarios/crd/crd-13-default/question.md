# A default value

Change CRD `reports.cr13.example.com` so that `spec.format` is `pdf` whenever a user leaves it out.

<details>
<summary>Hint 1</summary>

`default` sits next to `type`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl patch crd reports.cr13.example.com --type=json -p '[{"op":"add","path":"/spec/versions/0/schema/openAPIV3Schema/properties/spec/properties/format/default","value":"pdf"}]'
sleep 3
```

Built-in types do the same: you never wrote `restartPolicy: Always`, yet every Pod has it.

</details>
