# Keep replicas apart

Create a Deployment `web` in Namespace `sc09`, image `nginx:1.27-alpine`, `2` replicas with label `app: web`, so that **two of its Pods can never run on the same node**. They must be able to run on the control plane too, otherwise there is only one node for them.

<details>
<summary>Hint 1</summary>

`podAntiAffinity.requiredDuringSchedulingIgnoredDuringExecution` with `topologyKey: kubernetes.io/hostname`

</details>

<details>
<summary>Hint 2</summary>

Add a toleration for `node-role.kubernetes.io/control-plane`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: apps/v1
kind: Deployment
metadata: {name: web, namespace: sc09}
spec:
  replicas: 2
  selector:
    matchLabels: {app: web}
  template:
    metadata:
      labels: {app: web}
    spec:
      tolerations:
        - {key: node-role.kubernetes.io/control-plane, operator: Exists, effect: NoSchedule}
      affinity:
        podAntiAffinity:
          requiredDuringSchedulingIgnoredDuringExecution:
            - topologyKey: kubernetes.io/hostname
              labelSelector:
                matchLabels: {app: web}
      containers:
        - {name: nginx, image: "nginx:1.27-alpine"}
EOF
kubectl -n sc09 rollout status deploy/web --timeout=240s
```

Try scaling it to 3: the third Pod stays `Pending`, because there are only two nodes and the rule is required.

</details>
