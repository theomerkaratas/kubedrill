# Define a Backup resource

Create a namespaced CRD for kind `Backup`: group `lab.kubedrill.io`, plural `backups`, version `v1`, with a `spec` that has the string field `target`.

<details>
<summary>Hint</summary>

The CRD's name must be `<plural>.<group>`. The docs have a full example to copy.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata: {name: backups.lab.kubedrill.io}
spec:
  group: lab.kubedrill.io
  scope: Namespaced
  names: {kind: Backup, plural: backups, singular: backup}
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
              properties: {target: {type: string}}
EOF
```

</details>
