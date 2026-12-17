# No negative replicas

CRD `pools.c42.kubedrill.io` accepts any integer as `spec.size`. Make the API reject values below `1`.

<details>
<summary>Hint</summary>

`minimum: 1` next to `type: integer`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl patch crd pools.c42.kubedrill.io --type=json -p '[{"op":"add","path":"/spec/versions/0/schema/openAPIV3Schema/properties/spec/properties/size/minimum","value":1}]'
```

</details>
