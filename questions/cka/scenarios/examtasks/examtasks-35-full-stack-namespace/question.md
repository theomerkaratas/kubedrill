# A whole team environment

A new team starts today. Set up everything for it:

1. Namespace `team-pegasus` with the label `env=staging`
2. ResourceQuota `team` in it: at most `5` Pods, `requests.cpu` `1`, `requests.memory` `1Gi`
3. ConfigMap `shop-env` with `MODE=staging`
4. Deployment `shop`: `nginx:1.27-alpine`, 3 replicas, every key of the ConfigMap as environment variables, each Pod requesting `100m` CPU and `128Mi` memory
5. Service `shop` of type NodePort, port `80`, node port `31880`

<details>
<summary>Hint</summary>

`envFrom` with `configMapRef`. A NodePort number can only be set in YAML or with `kubectl create service nodeport --node-port`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl create namespace team-pegasus
kubectl label namespace team-pegasus env=staging
kubectl -n team-pegasus create quota team --hard=pods=5,requests.cpu=1,requests.memory=1Gi
kubectl -n team-pegasus create configmap shop-env --from-literal=MODE=staging
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: shop, namespace: team-pegasus}
spec:
  replicas: 3
  selector: {matchLabels: {app: shop}}
  template:
    metadata: {labels: {app: shop}}
    spec:
      containers:
        - name: shop
          image: nginx:1.27-alpine
          envFrom: [{configMapRef: {name: shop-env}}]
          resources: {requests: {cpu: 100m, memory: 128Mi}}
---
apiVersion: v1
kind: Service
metadata: {name: shop, namespace: team-pegasus}
spec:
  type: NodePort
  selector: {app: shop}
  ports: [{port: 80, nodePort: 31880}]
EOF
kubectl -n team-pegasus rollout status deployment shop --timeout=180s
```

</details>
