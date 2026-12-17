# One Pod per node

Implement the following in Namespace `project-ibex-api`:

- A Deployment `gatekeeper` with `2` replicas
- The Deployment and its Pods have the label `id=gatekeeper`
- First container `proxy` with image `nginx:1-alpine`
- Second container `anchor` with image `registry.k8s.io/pause:3.10`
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
  name: gatekeeper
  namespace: project-ibex-api
  labels: {id: gatekeeper}
spec:
  replicas: 2
  selector:
    matchLabels: {id: gatekeeper}
  template:
    metadata:
      labels: {id: gatekeeper}
    spec:
      affinity:
        podAntiAffinity:
          requiredDuringSchedulingIgnoredDuringExecution:
            - topologyKey: kubernetes.io/hostname
              labelSelector:
                matchLabels: {id: gatekeeper}
      containers:
        - {name: proxy, image: "nginx:1-alpine"}
        - {name: anchor, image: "registry.k8s.io/pause:3.10"}
EOF
for i in $(seq 40); do [ "$(kubectl -n project-ibex-api get deploy gatekeeper -o jsonpath='{.status.readyReplicas}')" = 1 ] && break; sleep 3; done
```

</details>
