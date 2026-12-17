# Read the schema

CRD `probes.c40.kubedrill.io` is installed. Find the **description** of its field `spec.interval` and write it to `/course/crd/40/desc.txt`.

<details>
<summary>Hint</summary>

`kubectl explain probes.spec.interval --api-version=c40.kubedrill.io/v1`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl get crd probes.c40.kubedrill.io -o jsonpath='{.spec.versions[0].schema.openAPIV3Schema.properties.spec.properties.interval.description}' > /course/crd/40/desc.txt
```

</details>
