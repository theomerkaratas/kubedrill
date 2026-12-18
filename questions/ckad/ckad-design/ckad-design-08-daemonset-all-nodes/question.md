# Run an agent on every node

In Namespace `ckad-daemonset-all-nodes` create a DaemonSet `node-agent` with image `busybox:1.36` that runs `sleep 3600`. It has to run on **every** node of the cluster, the control plane node included.

<details>
<summary>Hint 1</summary>

There is no `kubectl create daemonset`. Start from a Deployment YAML (`kubectl create deployment --dry-run=client -o yaml`) and change the `kind`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: DaemonSet
metadata:
  name: node-agent
  namespace: ckad-daemonset-all-nodes
spec:
  selector:
    matchLabels:
      app: node-agent
  template:
    metadata:
      labels:
        app: node-agent
    spec:
      tolerations:
        - key: node-role.kubernetes.io/control-plane
          operator: Exists
          effect: NoSchedule
      containers:
        - name: agent
          image: busybox:1.36
          command: ["sleep", "3600"]
EOF
```

</details>
