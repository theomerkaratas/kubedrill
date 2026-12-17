# One Pod on every node

Create a DaemonSet `agent` in Namespace `wl05`, image `busybox:1.36`, command `sleep 1d`, which runs on **every node, including the control plane**.

<details>
<summary>Hint 1</summary>

There is no `kubectl create daemonset`. Generate a Deployment with `--dry-run=client -o yaml`, change the kind, remove `replicas` and `strategy`. Or copy from the docs.

</details>

<details>
<summary>Hint 2</summary>

You need a toleration for `node-role.kubernetes.io/control-plane`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: apps/v1
kind: DaemonSet
metadata: {name: agent, namespace: wl05}
spec:
  selector:
    matchLabels: {app: agent}
  template:
    metadata:
      labels: {app: agent}
    spec:
      terminationGracePeriodSeconds: 0
      tolerations:
        - {key: node-role.kubernetes.io/control-plane, operator: Exists, effect: NoSchedule}
      containers:
        - {name: agent, image: "busybox:1.36", command: [sleep, 1d]}
EOF
kubectl -n wl05 rollout status ds/agent --timeout=180s
```

Without the toleration you get one Pod on the worker and nothing on the control plane.

</details>
