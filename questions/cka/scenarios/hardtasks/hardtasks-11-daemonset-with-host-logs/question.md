# An agent on every node

In Namespace `hard-agents` create a DaemonSet `log-agent`:

- image `busybox:1.36`, command `sleep 1d`
- one Pod on **every** node, including the control plane
- the node's `/var/log` mounted at `/host/log`, **read-only**
- CPU request `15m`, memory request and limit `24Mi`

<details>
<summary>Hint</summary>

`kubectl create deploy --dry-run=client -o yaml` is a quick skeleton. Change the kind and drop what a DaemonSet does not have.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: DaemonSet
metadata: {name: log-agent, namespace: hard-agents}
spec:
  selector:
    matchLabels: {app: log-agent}
  template:
    metadata:
      labels: {app: log-agent}
    spec:
      terminationGracePeriodSeconds: 0
      tolerations:
        - key: node-role.kubernetes.io/control-plane
          operator: Exists
          effect: NoSchedule
      containers:
        - name: agent
          image: busybox:1.36
          command: [sleep, 1d]
          resources:
            requests: {cpu: 15m, memory: 24Mi}
            limits: {memory: 24Mi}
          volumeMounts:
            - {name: logs, mountPath: /host/log, readOnly: true}
      volumes:
        - name: logs
          hostPath: {path: /var/log}
EOF
kubectl -n hard-agents rollout status daemonset/log-agent --timeout=180s
```

</details>
