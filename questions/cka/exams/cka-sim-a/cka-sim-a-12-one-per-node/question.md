# One Pod per node

Implement the following in Namespace `project-puma-web`:

- A Deployment `frontdoor` with `3` replicas
- The Deployment and its Pods have the label `id=frontdoor`
- First container `web` with image `nginx:1-alpine`
- Second container `holder` with image `registry.k8s.io/pause:3.10`
- There must never be more than **one** Pod of this Deployment on the same node. Use `topologyKey: kubernetes.io/hostname`

If there are more replicas than worker nodes, the extra Pods stay `Pending`. That is the expected result.

<details>
<summary>Hint</summary>

`podAntiAffinity` with `requiredDuringSchedulingIgnoredDuringExecution`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: frontdoor
  namespace: project-puma-web
  labels: {id: frontdoor}
spec:
  replicas: 3
  selector:
    matchLabels: {id: frontdoor}
  template:
    metadata:
      labels: {id: frontdoor}
    spec:
      affinity:
        podAntiAffinity:
          requiredDuringSchedulingIgnoredDuringExecution:
            - topologyKey: kubernetes.io/hostname
              labelSelector:
                matchLabels: {id: frontdoor}
      containers:
        - {name: web, image: "nginx:1-alpine"}
        - {name: holder, image: "registry.k8s.io/pause:3.10"}
EOF
for i in $(seq 40); do [ "$(kubectl -n project-puma-web get deploy frontdoor -o jsonpath='{.status.readyReplicas}')" = 1 ] && break; sleep 3; done
```

</details>
