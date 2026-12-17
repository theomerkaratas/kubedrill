# Add a second client without editing the first policy

All Pods are in Namespace `np18` and have the label `app: <pod name>`. The check sends real traffic.

Policy `existing` lets `web` reach `api`. Now `worker` must reach `api` too. **Do not edit `existing`.** `stranger` must stay blocked.

<details>
<summary>Hint 1</summary>

Create a second policy that selects `api`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: allow-worker, namespace: np18}
spec:
  podSelector: {matchLabels: {app: api}}
  policyTypes: [Ingress]
  ingress:
    - from:
        - {podSelector: {matchLabels: {app: worker}}}
EOF
```

This is how teams add access without touching a policy owned by somebody else.

</details>
