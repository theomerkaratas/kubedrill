# Remove an env var in an overlay

`/course/kz59/app` contains a kustomization with a Deployment `web` and a Service `web`, for Namespace `kz59`. Nothing is applied yet. The base sets `DEBUG=true` on the container. Remove that variable **with a patch**, keep `MODE`, and apply. Do not edit `deployment.yaml`.

<details>
<summary>Hint 1</summary>

A strategic merge patch with `$patch: delete` on the list item.

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /course/kz59/app/no-debug.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web
spec:
  template:
    spec:
      containers:
        - name: web
          env:
            - name: DEBUG
              $patch: delete
EOF
cat >> /course/kz59/app/kustomization.yaml <<'EOF'
patches:
  - path: no-debug.yaml
EOF
kubectl apply -k /course/kz59/app
```

Just leaving `DEBUG` out of a patch would have done nothing, because patches merge.

</details>
