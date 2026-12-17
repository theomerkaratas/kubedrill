# Publish a port of the node

Create Pod `status` in Namespace `yx-port` (image `nginx:1.27-alpine`) whose container port `80` is reachable on port `18088` of whichever node it runs on. No Service.

<details>
<summary>Hint</summary>

`ports[].hostPort`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: status, namespace: yx-port}
spec:
  containers:
    - name: web
      image: nginx:1.27-alpine
      ports: [{containerPort: 80, hostPort: 18088}]
EOF
```

</details>
