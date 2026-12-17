# Change an immutable ConfigMap

Deployment `edge` in Namespace `e-edge` gets its setting `TLS_PROTOCOLS` from ConfigMap `edge-config`. Security wants it to allow **only** `TLSv1.3`. The ConfigMap is marked immutable.

1. Change the value of `TLS_PROTOCOLS` to `TLSv1.3`, keeping the ConfigMap's name and keeping it immutable
2. Make sure the running Pod uses the new value

<details>
<summary>Hint</summary>

An immutable ConfigMap can only be deleted and created again. Environment variables are read once, when a container starts.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n e-edge delete configmap edge-config
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: ConfigMap
metadata: {name: edge-config, namespace: e-edge}
immutable: true
data:
  TLS_PROTOCOLS: TLSv1.3
EOF
kubectl -n e-edge rollout restart deployment edge
kubectl -n e-edge rollout status deployment edge --timeout=120s
```

</details>
