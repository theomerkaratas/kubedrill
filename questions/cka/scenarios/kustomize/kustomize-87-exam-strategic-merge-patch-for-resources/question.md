# Strategic merge patch for resources

There is a Kustomize project at `/course/kustomize-87` with a `base` and an `overlay` for Namespace `kx-req`. In the overlay, give container `web` a request of `50m` CPU and `64Mi` memory, using a patch. Don't edit the base. Apply it.

<details>
<summary>Hint</summary>

`patches:` with `path:` pointing to a partial Deployment.

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /course/kustomize-87/overlay/resources.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web
spec:
  template:
    spec:
      containers:
        - name: web
          resources:
            requests: {cpu: 50m, memory: 64Mi}
EOF
cat >> /course/kustomize-87/overlay/kustomization.yaml <<'EOF'
patches:
  - path: resources.yaml
EOF
kubectl apply -k /course/kustomize-87/overlay
```

</details>
