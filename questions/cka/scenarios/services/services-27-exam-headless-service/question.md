# Headless Service

Deployment `peer` in Namespace `dx-peers` needs a Service `peer` on port 80, where a DNS lookup returns the **IPs of the Pods** instead of a virtual IP.

<details>
<summary>Hint</summary>

`clusterIP: None`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Service
metadata: {name: peer, namespace: dx-peers}
spec:
  clusterIP: None
  selector: {app: peer}
  ports: [{port: 80}]
EOF
```

</details>
