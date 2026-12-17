# DaemonSet on every node

In Namespace `project-puma`, create a DaemonSet `log-shipper` with image `httpd:2-alpine` and labels `id=log-shipper` and `team=observability`. Its Pods should request `15m` CPU and `24Mi` memory, and they must run on **all nodes, including the control plane**.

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
  name: log-shipper
  namespace: project-puma
  labels: {id: log-shipper, team: observability}
spec:
  selector:
    matchLabels: {id: log-shipper}
  template:
    metadata:
      labels: {id: log-shipper, team: observability}
    spec:
      tolerations:
        - {key: node-role.kubernetes.io/control-plane, operator: Exists, effect: NoSchedule}
      containers:
        - name: main
          image: httpd:2-alpine
          resources:
            requests: {cpu: 15m, memory: 24Mi}
EOF
kubectl -n project-puma rollout status ds/log-shipper --timeout=180s
```

</details>
