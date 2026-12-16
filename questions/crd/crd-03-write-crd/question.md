# Write a CRD

Create a namespaced CRD for kind `Backup`, plural `backups`, group `cr03.example.com`, version `v1`, with one string field `spec.database`.

<details>
<summary>Hint 1</summary>

Copy the example from the docs page "Extend the Kubernetes API with CustomResourceDefinitions" and trim it.

</details>

<details>
<summary>Hint 2</summary>

`metadata.name` must be `backups.cr03.example.com`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: backups.cr03.example.com
spec:
  group: cr03.example.com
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
              properties:
                database: {type: string, description: "Name of the database to back up"}
EOF
kubectl wait --for=condition=Established crd/backups.cr03.example.com --timeout=60s
```

If `metadata.name` doesn't match `plural.group`, the API server rejects the CRD. It is the most common mistake here.

</details>
