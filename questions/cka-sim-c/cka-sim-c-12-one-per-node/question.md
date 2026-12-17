# One Pod per node

Implement the following in Namespace `project-yak-web`:

- A Deployment `resolver` with `4` replicas
- The Deployment and its Pods have the label `id=resolver`
- First container `server` with image `nginx:1-alpine`
- Second container `sidekick` with image `registry.k8s.io/pause:3.10`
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
  name: resolver
  namespace: project-yak-web
  labels: {id: resolver}
spec:
  replicas: 4
  selector:
    matchLabels: {id: resolver}
  template:
    metadata:
      labels: {id: resolver}
    spec:
      affinity:
        podAntiAffinity:
          requiredDuringSchedulingIgnoredDuringExecution:
            - topologyKey: kubernetes.io/hostname
              labelSelector:
                matchLabels: {id: resolver}
      containers:
        - {name: server, image: "nginx:1-alpine"}
        - {name: sidekick, image: "registry.k8s.io/pause:3.10"}
EOF
for i in $(seq 40); do [ "$(kubectl -n project-yak-web get deploy resolver -o jsonpath='{.status.readyReplicas}')" = 1 ] && break; sleep 3; done
```

</details>
