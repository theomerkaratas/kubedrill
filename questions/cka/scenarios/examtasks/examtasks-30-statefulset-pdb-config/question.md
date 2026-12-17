# StatefulSet with config and a disruption budget

In Namespace `team-pavo`, a headless Service `queue` already exists.

1. Create ConfigMap `queue-config` with the key `max_connections` set to `250`
2. Create StatefulSet `queue`: image `nginx:1.27-alpine`, 3 replicas, label `app: queue`, governed by Service `queue`, with the ConfigMap mounted as a directory at `/etc/queue`
3. Create PodDisruptionBudget `queue` which keeps at least 2 of its Pods available

<details>
<summary>Hint</summary>

`kubectl create configmap`, `kubectl create pdb --help`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n team-pavo create configmap queue-config --from-literal=max_connections=250
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: StatefulSet
metadata: {name: queue, namespace: team-pavo}
spec:
  serviceName: queue
  replicas: 3
  selector: {matchLabels: {app: queue}}
  template:
    metadata: {labels: {app: queue}}
    spec:
      terminationGracePeriodSeconds: 2
      containers:
        - name: queue
          image: nginx:1.27-alpine
          volumeMounts: [{name: config, mountPath: /etc/queue}]
      volumes:
        - name: config
          configMap: {name: queue-config}
EOF
kubectl -n team-pavo create pdb queue --selector=app=queue --min-available=2
kubectl -n team-pavo rollout status statefulset queue --timeout=180s
```

</details>
