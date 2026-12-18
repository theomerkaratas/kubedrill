# Open only the paths of a three-tier app

Namespace `harder-02` runs three Pods: `web` (label `tier: web`), `api` (`tier: api`, port `8080`) and `db` (`tier: db`, port `5432`). A NetworkPolicy `deny-all` blocks all ingress and egress.

Add NetworkPolicies so that:

- `web` can reach `api` on port `8080`
- `api` can reach `db` on port `5432`
- `web` and `api` can resolve DNS names
- nothing else is allowed (`web` cannot reach `db`, and `db` cannot start connections)

**Constraints**
- Do **not** change or delete NetworkPolicy `deny-all`

<details>
<summary>Hint</summary>

Both sides need a rule: the egress of the caller and the ingress of the target. DNS is UDP and TCP port 53 to the `kube-system` Namespace.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: web-egress, namespace: harder-02}
spec:
  podSelector: {matchLabels: {tier: web}}
  policyTypes: [Egress]
  egress:
    - to: [{podSelector: {matchLabels: {tier: api}}}]
      ports: [{port: 8080, protocol: TCP}]
    - to: [{namespaceSelector: {matchLabels: {kubernetes.io/metadata.name: kube-system}}}]
      ports: [{port: 53, protocol: UDP}, {port: 53, protocol: TCP}]
---
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: api-in-out, namespace: harder-02}
spec:
  podSelector: {matchLabels: {tier: api}}
  policyTypes: [Ingress, Egress]
  ingress:
    - from: [{podSelector: {matchLabels: {tier: web}}}]
      ports: [{port: 8080, protocol: TCP}]
  egress:
    - to: [{podSelector: {matchLabels: {tier: db}}}]
      ports: [{port: 5432, protocol: TCP}]
    - to: [{namespaceSelector: {matchLabels: {kubernetes.io/metadata.name: kube-system}}}]
      ports: [{port: 53, protocol: UDP}, {port: 53, protocol: TCP}]
---
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: db-ingress, namespace: harder-02}
spec:
  podSelector: {matchLabels: {tier: db}}
  policyTypes: [Ingress]
  ingress:
    - from: [{podSelector: {matchLabels: {tier: api}}}]
      ports: [{port: 5432, protocol: TCP}]
EOF
```

</details>
