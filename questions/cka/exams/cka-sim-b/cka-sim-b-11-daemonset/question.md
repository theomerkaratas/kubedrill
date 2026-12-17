# DaemonSet on every node

In Namespace `project-ibex`, create a DaemonSet `node-probe` with image `nginx:1-alpine` and labels `id=node-probe` and `team=platform`. Its Pods should request `20m` CPU and `32Mi` memory, and they must run on **all nodes, including the control plane**.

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
  name: node-probe
  namespace: project-ibex
  labels: {id: node-probe, team: platform}
spec:
  selector:
    matchLabels: {id: node-probe}
  template:
    metadata:
      labels: {id: node-probe, team: platform}
    spec:
      tolerations:
        - {key: node-role.kubernetes.io/control-plane, operator: Exists, effect: NoSchedule}
      containers:
        - name: main
          image: nginx:1-alpine
          resources:
            requests: {cpu: 20m, memory: 32Mi}
EOF
kubectl -n project-ibex rollout status ds/node-probe --timeout=180s
```

</details>
