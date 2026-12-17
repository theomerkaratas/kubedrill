# Open one port through a default deny

Pod `web-probe` and Service `web-probe-svc` run in Namespace `f-web`. The Service is unreachable because NetworkPolicy `default-deny` blocks all incoming traffic in that Namespace.

Create NetworkPolicy `allow-web-probe` which allows ingress **from all sources** to the `web-probe` Pod on TCP port `80`, and to no other Pod.

Don't delete or change any existing object.

<details>
<summary>Hint</summary>

An ingress rule with `ports` and no `from` allows every source. Look at the labels of the Pod.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: allow-web-probe, namespace: f-web}
spec:
  podSelector: {matchLabels: {app: web-probe}}
  policyTypes: [Ingress]
  ingress:
    - ports:
        - {protocol: TCP, port: 80}
EOF
```

</details>
