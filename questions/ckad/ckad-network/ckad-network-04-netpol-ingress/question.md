# Restrict who may reach a database

Namespace `ckad-netpol-ingress` has the Pods `db` (label `app: db`, port 5432), `api` (label `role: api`) and `other` (label `role: other`).

Create a NetworkPolicy `db-allow-api` in `ckad-netpol-ingress` so that the `db` Pod accepts connections on TCP port `5432` **only** from Pods with the label `role: api`. Do not restrict any other Pod.

<details>
<summary>Hint 1</summary>

`spec.podSelector` selects the `db` Pod, `ingress[].from[].podSelector` the allowed clients.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'YAML'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: db-allow-api
  namespace: ckad-netpol-ingress
spec:
  podSelector:
    matchLabels:
      app: db
  policyTypes: ["Ingress"]
  ingress:
    - from:
        - podSelector:
            matchLabels:
              role: api
      ports:
        - protocol: TCP
          port: 5432
YAML
```

</details>
