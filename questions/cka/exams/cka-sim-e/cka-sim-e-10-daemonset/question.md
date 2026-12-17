# An agent on every node

Create DaemonSet `disk-agent` in Namespace `e-agents` (the Namespace exists):

- image `busybox:1.36`, command `sleep infinity`
- requests `20m` CPU and `32Mi` memory
- it must run on **every** node, including the control plane

<details>
<summary>Hint</summary>

The control plane has a taint. Look at it with `kubectl describe node`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: DaemonSet
metadata: {name: disk-agent, namespace: e-agents}
spec:
  selector: {matchLabels: {app: disk-agent}}
  template:
    metadata: {labels: {app: disk-agent}}
    spec:
      terminationGracePeriodSeconds: 2
      tolerations:
        - {key: node-role.kubernetes.io/control-plane, operator: Exists, effect: NoSchedule}
      containers:
        - name: agent
          image: busybox:1.36
          command: [sleep, infinity]
          resources: {requests: {cpu: 20m, memory: 32Mi}}
EOF
kubectl -n e-agents rollout status daemonset disk-agent --timeout=180s
```

</details>
