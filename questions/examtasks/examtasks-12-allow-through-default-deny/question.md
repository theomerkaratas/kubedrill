# Open one path through a default deny

All ingress in Namespace `fintech` is denied by NetworkPolicy `default-deny-ingress`.

Allow Pods labelled `app=frontend` to reach the Pod labelled `app=api` on TCP port `8080`. Nothing else may be opened: Pod `intern` must stay blocked, and port `9090` of the api must stay closed.

**Constraints**
- Do **not** modify or delete NetworkPolicy `default-deny-ingress`
- Do **not** change any Pod or its labels

<details>
<summary>Hint</summary>

One new NetworkPolicy that selects the api, with a `from` and a `ports` in the same rule.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: frontend-to-api
  namespace: fintech
spec:
  podSelector:
    matchLabels: {app: api}
  policyTypes: [Ingress]
  ingress:
    - from:
        - podSelector:
            matchLabels: {app: frontend}
      ports:
        - port: 8080
EOF
```

</details>
