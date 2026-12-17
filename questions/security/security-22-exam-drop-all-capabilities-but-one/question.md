# Drop all capabilities but one

Create Pod `web` in Namespace `hx-cap` (image `nginx:1.27-alpine`) whose container drops **all** capabilities and adds back only `NET_BIND_SERVICE`. It doesn't need to become ready.

<details>
<summary>Hint</summary>

`capabilities.drop` and `capabilities.add`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: web, namespace: hx-cap}
spec:
  containers:
    - name: web
      image: nginx:1.27-alpine
      securityContext:
        capabilities:
          drop: [ALL]
          add: [NET_BIND_SERVICE]
EOF
```

</details>
