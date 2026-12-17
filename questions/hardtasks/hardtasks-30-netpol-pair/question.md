# Lock down both directions

In Namespace `hardtasks-30` create NetworkPolicy `deny-all` which denies all ingress for every Pod, and NetworkPolicy `allow-api` which allows Pods labelled `role=web` to reach Pods labelled `role=api` on TCP `8080`. Only the objects are checked.

<details>
<summary>Hint</summary>

An empty `podSelector` selects every Pod.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: deny-all, namespace: hardtasks-30}
spec:
  podSelector: {}
  policyTypes: [Ingress]
---
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: allow-api, namespace: hardtasks-30}
spec:
  podSelector: {matchLabels: {role: api}}
  policyTypes: [Ingress]
  ingress:
    - from: [{podSelector: {matchLabels: {role: web}}}]
      ports: [{protocol: TCP, port: 8080}]
YAML
```

</details>
