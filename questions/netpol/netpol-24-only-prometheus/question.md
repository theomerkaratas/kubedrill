# Only Prometheus, only from monitoring

Pod `api` (label `app: api`) in Namespace `np24` exposes metrics on port `9100`. Namespace `np24-mon` contains Pods `prom` (label `app: prometheus`) and `shell` (label `app: shell`).

Allow **only the Prometheus Pod from Namespace `np24-mon`** to reach `api`. The check sends real traffic.

<details>
<summary>Hint 1</summary>

Every Namespace has the label `kubernetes.io/metadata.name`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: metrics, namespace: np24}
spec:
  podSelector: {matchLabels: {app: api}}
  policyTypes: [Ingress]
  ingress:
    - from:
        - namespaceSelector: {matchLabels: {kubernetes.io/metadata.name: np24-mon}}
          podSelector: {matchLabels: {app: prometheus}}
      ports: [{protocol: TCP, port: 9100}]
EOF
```

One stray `-` before `podSelector` would have opened `api` to every Pod in `np24-mon`.

</details>
