# Run on the control plane

Create Pod `inspector` in `scheduling-37` (image `nginx:1.27-alpine`) which is **scheduled by the scheduler** onto `cka-control-plane`. Don't use `nodeName`, and don't touch the node's taints.

<details>
<summary>Hint</summary>

You need both a toleration and a nodeSelector.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: inspector, namespace: scheduling-37}
spec:
  nodeSelector: {kubernetes.io/hostname: cka-control-plane}
  tolerations: [{key: node-role.kubernetes.io/control-plane, operator: Exists, effect: NoSchedule}]
  containers: [{name: web, image: "nginx:1.27-alpine"}]
YAML
```

</details>
