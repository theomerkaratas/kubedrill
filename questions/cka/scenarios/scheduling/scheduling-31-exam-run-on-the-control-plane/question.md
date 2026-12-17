# Run on the control plane

Create Pod `node-report` in Namespace `sx-admin` (image `busybox:1.36`, command `sleep 1d`) which runs on a node with the label `node-role.kubernetes.io/control-plane`. Select the node by that label, not by its name.

<details>
<summary>Hint</summary>

You need a `nodeSelector` **and** a toleration for the control plane taint.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: node-report, namespace: sx-admin}
spec:
  nodeSelector: {node-role.kubernetes.io/control-plane: ""}
  tolerations:
    - {key: node-role.kubernetes.io/control-plane, operator: Exists, effect: NoSchedule}
  containers:
    - {name: c, image: "busybox:1.36", command: [sleep, 1d]}
EOF
```

</details>
