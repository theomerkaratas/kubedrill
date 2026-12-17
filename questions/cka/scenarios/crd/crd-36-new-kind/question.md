# Define a Backup kind

Create a namespaced CRD for kind `Backup`, group `c36.kubedrill.io`, plural `backups`, version `v1`, with a string field `spec.target`.

<details>
<summary>Hint</summary>

Docs: "Extend the Kubernetes API with CustomResourceDefinitions".

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata: {name: backups.c36.kubedrill.io}
spec:
  group: c36.kubedrill.io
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
                target: {type: string}
YAML
```

</details>
