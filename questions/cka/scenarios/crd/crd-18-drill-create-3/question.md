# Drill: Create a CRD (3/5)

Create a namespaced CustomResourceDefinition for kind `Report` (plural `reports`) in group `drcrd18.drill.io`, with one served and stored version `v1` whose schema is an object that preserves unknown fields.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: reports.drcrd18.drill.io
spec:
  group: drcrd18.drill.io
  scope: Namespaced
  names: {kind: Report, plural: reports, singular: report}
  versions:
    - name: v1
      served: true
      storage: true
      schema:
        openAPIV3Schema:
          type: object
          x-kubernetes-preserve-unknown-fields: true
EOF
```

Try the next repetition without looking at the solution.

</details>
