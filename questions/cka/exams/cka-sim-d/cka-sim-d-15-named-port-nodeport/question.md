# A named port and a NodePort

Deployment `status-page` in Namespace `d-status` serves on port 80, but the port is not declared.

1. Declare container port `80`/TCP in the Deployment, with the name `http`
2. Create a NodePort Service `status-page` on port `8080` which targets that port **by its name**, using node port `31815`

<details>
<summary>Hint</summary>

`targetPort` takes a number or a name.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n d-status patch deployment status-page -p '{"spec":{"template":{"spec":{"containers":[{"name":"nginx","ports":[{"name":"http","containerPort":80,"protocol":"TCP"}]}]}}}}'
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Service
metadata: {name: status-page, namespace: d-status}
spec:
  type: NodePort
  selector: {app: status-page}
  ports: [{port: 8080, targetPort: http, nodePort: 31815}]
EOF
kubectl -n d-status rollout status deployment status-page --timeout=120s
```

</details>
