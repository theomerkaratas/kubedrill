# Environment variable from a generated ConfigMap

There is a Kustomize project at `/course/kustomize-96` with a `base` and an `overlay` for Namespace `kx-env`. Generate a ConfigMap `flags` with `FEATURE_X=on` (keep the hash suffix) and make container `web` load it with `envFrom`, through a patch in the overlay. Apply it.

<details>
<summary>Hint</summary>

Reference the name `flags`. Kustomize replaces it with the hashed name.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/kustomize-96/overlay/kustomization.yaml <<'EOF'
configMapGenerator:
  - name: flags
    literals: [FEATURE_X=on]
patches:
  - patch: |
      apiVersion: apps/v1
      kind: Deployment
      metadata:
        name: web
      spec:
        template:
          spec:
            containers:
              - name: web
                envFrom:
                  - configMapRef: {name: flags}
EOF
kubectl apply -k /course/kustomize-96/overlay
```

</details>
