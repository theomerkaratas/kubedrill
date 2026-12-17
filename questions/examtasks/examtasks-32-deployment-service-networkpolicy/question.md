# Backend, Service and a NetworkPolicy

Namespaces `team-phoenix` and `team-phoenix-web` exist.

1. In `team-phoenix`, create Deployment `orders` (`nginx:1.27-alpine`, label `app=orders`) and ClusterIP Service `orders` on port `80`
2. In `team-phoenix`, create NetworkPolicy `orders-ingress` which applies to the `orders` Pods and allows incoming traffic **only** on TCP port `80` and **only** from Pods in Namespace `team-phoenix-web`

<details>
<summary>Hint</summary>

`kubectl create deployment` already sets the label `app=orders`. Search "NetworkPolicy" in the docs and keep one `from` entry.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n team-phoenix create deployment orders --image=nginx:1.27-alpine
kubectl -n team-phoenix expose deployment orders --port=80
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: orders-ingress, namespace: team-phoenix}
spec:
  podSelector: {matchLabels: {app: orders}}
  policyTypes: [Ingress]
  ingress:
    - from:
        - namespaceSelector:
            matchLabels: {kubernetes.io/metadata.name: team-phoenix-web}
      ports:
        - {protocol: TCP, port: 80}
EOF
kubectl -n team-phoenix rollout status deployment orders --timeout=120s
```

</details>
