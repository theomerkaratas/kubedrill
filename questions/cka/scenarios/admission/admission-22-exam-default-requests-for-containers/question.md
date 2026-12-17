# Default requests for containers

Containers created in Namespace `jx-def` without resource requests must automatically get a request of `75m` CPU and `96Mi` memory. Create LimitRange `defaults` for that.

<details>
<summary>Hint</summary>

`defaultRequest` in a LimitRange of type `Container`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: LimitRange
metadata: {name: defaults, namespace: jx-def}
spec:
  limits:
    - type: Container
      defaultRequest: {cpu: 75m, memory: 96Mi}
EOF
```

</details>
