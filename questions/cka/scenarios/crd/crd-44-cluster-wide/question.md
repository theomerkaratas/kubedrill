# A cluster-scoped kind

Create a **cluster-scoped** CRD for kind `Region`, group `c44.kubedrill.io`, plural `regions`, version `v1`, and create the Region `eu-west`.

<details>
<summary>Hint</summary>

`scope: Cluster`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata: {name: regions.c44.kubedrill.io}
spec:
  group: c44.kubedrill.io
  scope: Cluster
  names: {kind: Region, plural: regions, singular: region}
  versions: [{name: v1, served: true, storage: true, schema: {openAPIV3Schema: {type: object}}}]
YAML
kubectl wait --for=condition=Established crd/regions.c44.kubedrill.io --timeout=60s
sleep 3
printf 'apiVersion: c44.kubedrill.io/v1\nkind: Region\nmetadata: {name: eu-west}\n' | kubectl apply -f -
```

</details>
