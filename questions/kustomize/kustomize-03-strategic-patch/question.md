# Add resource requests and limits

The staging application from `/course/k3/overlays/staging` is running in Namespace `k-staging` without any resource requests or limits.

1. Add a **strategic merge patch** to the staging overlay which gives container `nginx` of Deployment `search` a memory request of `64Mi` and a memory limit of `128Mi`
2. Apply the overlay
3. Do not modify the base

<details>
<summary>Hint 1</summary>

Write only the part of the Deployment you want to change, as normal YAML, and let Kustomize merge it in.

</details>

<details>
<summary>Hint 2</summary>

Put a partial Deployment (same `name`, same container name, plus `resources:`) into a file and reference it with `patches: [{path: <file>}]`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k3/overlays/staging
cat > resources-patch.yaml <<EOF
apiVersion: apps/v1
kind: Deployment
metadata:
  name: search
spec:
  template:
    spec:
      containers:
        - name: nginx
          resources:
            requests:
              memory: 64Mi
            limits:
              memory: 128Mi
EOF
cat >> kustomization.yaml <<EOF
patches:
  - path: resources-patch.yaml
EOF

kubectl diff -k . || true
kubectl apply -k .
```

</details>
