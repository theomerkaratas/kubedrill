# DaemonSet on every node

In Namespace `project-yak`, create a DaemonSet `cache-warmer` with image `httpd:2-alpine` and labels `id=cache-warmer` and `team=storage`. Its Pods should request `12m` CPU and `20Mi` memory, and they must run on **all nodes, including the control plane**.

<details>
<summary>Hint</summary>

There is no `kubectl create daemonset`. Start from a Deployment manifest. Then look at the taints of the control plane.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: DaemonSet
metadata:
  name: cache-warmer
  namespace: project-yak
  labels: {id: cache-warmer, team: storage}
spec:
  selector:
    matchLabels: {id: cache-warmer}
  template:
    metadata:
      labels: {id: cache-warmer, team: storage}
    spec:
      tolerations:
        - {key: node-role.kubernetes.io/control-plane, operator: Exists, effect: NoSchedule}
      containers:
        - name: main
          image: httpd:2-alpine
          resources:
            requests: {cpu: 12m, memory: 20Mi}
EOF
kubectl -n project-yak rollout status ds/cache-warmer --timeout=180s
```

</details>
