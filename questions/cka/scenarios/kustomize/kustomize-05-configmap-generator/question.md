# Configure an application with a generated ConfigMap

Application `theme` is deployed in Namespace `k-theme` from `/course/k5/overlays/dev`.

1. Add a `configMapGenerator` to the overlay which creates a ConfigMap `theme-config` with the keys `COLOR=blue` and `MODE=dark`
2. Make all keys available as environment variables in container `nginx`, using a patch in the overlay
3. Keep the default hash suffix of the ConfigMap
4. Apply the overlay

<details>
<summary>Hint 1</summary>

There are two parts: generating the ConfigMap, and making the container read it.

</details>

<details>
<summary>Hint 2</summary>

`configMapGenerator` with `literals` for the first part, and a patch which adds `envFrom` with a `configMapRef` for the second.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k5/overlays/dev
cat > env-patch.yaml <<EOF
apiVersion: apps/v1
kind: Deployment
metadata:
  name: theme
spec:
  template:
    spec:
      containers:
        - name: nginx
          envFrom:
            - configMapRef:
                name: theme-config
EOF
cat >> kustomization.yaml <<EOF
configMapGenerator:
  - name: theme-config
    literals:
      - COLOR=blue
      - MODE=dark
patches:
  - path: env-patch.yaml
EOF

kubectl kustomize .
kubectl apply -k .
kubectl -n k-theme get cm
```

You write `theme-config` in the patch. Kustomize rewrites the reference to the hashed name.

</details>
