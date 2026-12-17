# Add a port to a Service

`/course/kz65/app` contains a kustomization with a Deployment `web` and a Service `web`, for Namespace `kz65`. Nothing is applied yet. Add a second port to Service `web`: name `metrics`, port `9113`. Keep the existing port 80. Use a JSON patch and apply.

<details>
<summary>Hint 1</summary>

`op: add`, `path: /spec/ports/-`

</details>

<details>
<summary>Show solution</summary>

```bash
cat > /course/kz65/app/metrics.yaml <<'EOF'
- op: add
  path: /spec/ports/-
  value: {name: metrics, port: 9113}
EOF
cat >> /course/kz65/app/kustomization.yaml <<'EOF'
patches:
  - path: metrics.yaml
    target: {kind: Service, name: web}
EOF
kubectl apply -k /course/kz65/app
```

A JSON patch has no name inside it, which is why `target` is required.

</details>
