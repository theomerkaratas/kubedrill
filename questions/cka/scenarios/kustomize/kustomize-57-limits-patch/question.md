# Add resource limits with a patch

`/course/kz57/app` contains a kustomization with a Deployment `web` and a Service `web`, for Namespace `kz57`. Nothing is applied yet. Add a kustomize patch that gives container `web` a memory request of `64Mi` and a memory limit of `128Mi`, then apply. Do not edit `deployment.yaml`.

<details>
<summary>Hint 1</summary>

Add a `patches:` entry with `path:` pointing at a new file.

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /course/kz57/app/limits.yaml <<'EOF'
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
            requests: {memory: 64Mi}
            limits: {memory: 128Mi}
EOF
cat >> /course/kz57/app/kustomization.yaml <<'EOF'
patches:
  - path: limits.yaml
EOF
kubectl apply -k /course/kz57/app
```

The image and env from the base survived, because the patch did not mention them.

</details>
