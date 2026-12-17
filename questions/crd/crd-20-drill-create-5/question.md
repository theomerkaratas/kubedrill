# Drill: Create a CRD (5/5)

Create a namespaced CustomResourceDefinition for kind `Ticket` (plural `tickets`) in group `drcrd20.drill.io`, with one served and stored version `v1` whose schema is an object that preserves unknown fields.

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
  name: tickets.drcrd20.drill.io
spec:
  group: drcrd20.drill.io
  scope: Namespaced
  names: {kind: Ticket, plural: tickets, singular: ticket}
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
