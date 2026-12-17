# An agent on every node

Create DaemonSet `log-shipper` in Namespace `i-agents` with image `busybox:1.36`, running `sleep infinity`. One Pod must run on **every** node of the cluster, including the control plane.

<details>
<summary>Hint</summary>

There is no `kubectl create daemonset`: start from a Deployment manifest. What keeps Pods off the control plane?

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: DaemonSet
metadata: {name: log-shipper, namespace: i-agents}
spec:
  selector: {matchLabels: {app: log-shipper}}
  template:
    metadata: {labels: {app: log-shipper}}
    spec:
      terminationGracePeriodSeconds: 1
      tolerations:
        - {key: node-role.kubernetes.io/control-plane, operator: Exists, effect: NoSchedule}
      containers:
        - name: shipper
          image: busybox:1.36
          command: [sleep, infinity]
EOF
kubectl -n i-agents rollout status daemonset log-shipper --timeout=180s
```

</details>
