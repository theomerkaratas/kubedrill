# Generate a Secret and use it

`/course/kz69/app` contains a kustomization with a Deployment `web` and a Service `web`, for Namespace `kz69`. Nothing is applied yet. Generate a Secret `db` with the key `PASSWORD=practice-only` (keep the hash suffix), and load it into container `web` with `envFrom` using a patch. Apply.

<details>
<summary>Hint 1</summary>

`secretGenerator` with `literals`, plus a strategic merge patch that says `secretRef: {name: db}`.

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /course/kz69/app/env.yaml <<'EOF'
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
            - secretRef: {name: db}
EOF
cat >> /course/kz69/app/kustomization.yaml <<'EOF'
secretGenerator:
  - name: db
    literals: [PASSWORD=practice-only]
patches:
  - path: env.yaml
EOF
kubectl apply -k /course/kz69/app
```

You never typed the hashed name. Change the password and the name changes, which makes the Deployment roll out new Pods.

</details>
