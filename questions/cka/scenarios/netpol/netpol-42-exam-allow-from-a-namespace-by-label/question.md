# Allow from a Namespace by label

In Namespace `npx-api`, create NetworkPolicy `from-web` so that Pods labelled `app=api` accept traffic on TCP `8080` only from Pods in Namespaces labelled `tier=web`.

<details>
<summary>Hint</summary>

`namespaceSelector` inside `from`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: from-web, namespace: npx-api}
spec:
  podSelector:
    matchLabels: {app: api}
  policyTypes: [Ingress]
  ingress:
    - from:
        - namespaceSelector:
            matchLabels: {tier: web}
      ports:
        - {protocol: TCP, port: 8080}
EOF
```

</details>
