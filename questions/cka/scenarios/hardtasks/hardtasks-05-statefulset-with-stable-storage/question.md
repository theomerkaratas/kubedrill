# StatefulSet with stable names and storage

In Namespace `hard-queue` create a StatefulSet `broker` with:

- 2 replicas, image `busybox:1.36`, command `sleep 1d`
- governed by a headless Service `broker-peers` on port `7000`
- one claim per replica from a template named `data`, `64Mi`, `ReadWriteOnce`, default storage class, mounted at `/data`

Then write the text `leader` into `/data/role` on `broker-0` and `follower` into `/data/role` on `broker-1`.

<details>
<summary>Hint</summary>

`serviceName` must match the headless Service (`clusterIP: None`).

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Service
metadata: {name: broker-peers, namespace: hard-queue}
spec:
  clusterIP: None
  selector: {app: broker}
  ports: [{port: 7000}]
---
apiVersion: apps/v1
kind: StatefulSet
metadata: {name: broker, namespace: hard-queue}
spec:
  replicas: 2
  serviceName: broker-peers
  selector:
    matchLabels: {app: broker}
  template:
    metadata:
      labels: {app: broker}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: main
          image: busybox:1.36
          command: [sleep, 1d]
          volumeMounts:
            - {name: data, mountPath: /data}
  volumeClaimTemplates:
    - metadata: {name: data}
      spec:
        accessModes: [ReadWriteOnce]
        resources: {requests: {storage: 64Mi}}
EOF
kubectl -n hard-queue rollout status statefulset/broker --timeout=240s
kubectl -n hard-queue exec broker-0 -- sh -c 'echo leader > /data/role'
kubectl -n hard-queue exec broker-1 -- sh -c 'echo follower > /data/role'
```

</details>
