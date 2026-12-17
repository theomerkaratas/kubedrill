# NodePort on a fixed port

Expose Deployment `shop` in Namespace `dx-shop` with a Service `shop` of type `NodePort`: Service port `80`, node port `31880`.

<details>
<summary>Hint</summary>

`kubectl create service nodeport` has `--node-port`, but check the selector it generates.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Service
metadata: {name: shop, namespace: dx-shop}
spec:
  type: NodePort
  selector: {app: shop}
  ports: [{port: 80, targetPort: 80, nodePort: 31880}]
EOF
```

</details>
