# A CRD, a resource of it, and who may read it

1. Create a namespaced CRD `reports.ops.kubedrill.io` (group `ops.kubedrill.io`, kind `Report`, version `v1`) whose `spec` has a required string field `owner`
2. In Namespace `team-lyra`, create a `Report` named `weekly` with owner `finance`
3. Create ServiceAccount `auditor` in that Namespace, which may `get` and `list` reports there and nothing else (Role and RoleBinding both named `report-reader`)

<details>
<summary>Hint</summary>

The name of a CRD is `<plural>.<group>`. In the Role, the resource is `reports.ops.kubedrill.io`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: reports.ops.kubedrill.io
spec:
  group: ops.kubedrill.io
  scope: Namespaced
  names: {kind: Report, plural: reports, singular: report}
  versions:
    - name: v1
      served: true
      storage: true
      schema:
        openAPIV3Schema:
          type: object
          properties:
            spec:
              type: object
              required: [owner]
              properties:
                owner: {type: string}
EOF
kubectl wait --for=condition=Established crd/reports.ops.kubedrill.io --timeout=60s
sleep 3
kubectl apply -f - <<'EOF'
apiVersion: ops.kubedrill.io/v1
kind: Report
metadata: {name: weekly, namespace: team-lyra}
spec: {owner: finance}
EOF
kubectl -n team-lyra create serviceaccount auditor
kubectl -n team-lyra create role report-reader --verb=get,list --resource=reports.ops.kubedrill.io
kubectl -n team-lyra create rolebinding report-reader --role=report-reader --serviceaccount=team-lyra:auditor
```

</details>
