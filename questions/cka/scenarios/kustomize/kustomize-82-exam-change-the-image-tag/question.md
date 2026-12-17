# Change the image tag

There is a Kustomize project at `/course/kustomize-82` with a `base` and an `overlay` for Namespace `kx-users`. Make the overlay run image `httpd:2-alpine` instead of `nginx:1.27-alpine`, without patching the Deployment YAML, and apply it.

<details>
<summary>Hint</summary>

Look up the `images` field: `newName` and `newTag`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat >> /course/kustomize-82/overlay/kustomization.yaml <<'EOF'
images:
  - name: nginx
    newName: httpd
    newTag: 2-alpine
EOF
kubectl apply -k /course/kustomize-82/overlay
```

</details>
