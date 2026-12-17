# Allow the internet except private ranges

Pods labelled `app=scanner` in Namespace `npx-scan` may connect to any IPv4 address **except** `10.0.0.0/8`, and nowhere else. Create NetworkPolicy `external-only` for this.

<details>
<summary>Hint</summary>

`ipBlock` has `cidr` and `except`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: external-only, namespace: npx-scan}
spec:
  podSelector:
    matchLabels: {app: scanner}
  policyTypes: [Egress]
  egress:
    - to:
        - ipBlock:
            cidr: 0.0.0.0/0
            except: [10.0.0.0/8]
EOF
```

</details>
