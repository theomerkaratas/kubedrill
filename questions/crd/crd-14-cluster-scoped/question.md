# A type without a Namespace

Create a **cluster-scoped** CRD for kind `Report`, plural `reports`, group `cr14.example.com`, version `v1`, with a string field `spec.format`.

<details>
<summary>Hint 1</summary>

`spec.scope: Cluster`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: reports.cr14.example.com
spec:
  group: cr14.example.com
  scope: Cluster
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
              properties:
                format: {type: string}
EOF
kubectl wait --for=condition=Established crd/reports.cr14.example.com --timeout=60s
```

`kubectl api-resources` shows it with `NAMESPACED false`.

</details>
