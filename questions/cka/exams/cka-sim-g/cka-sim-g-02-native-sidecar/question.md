# A native log sidecar

Create Deployment `audit-trail` in Namespace `g-logging` with 1 replica, image `busybox:1.36` for both containers:

1. A regular container `writer` which creates `/var/log/audit` and runs:
   ```
   while true; do echo "audit event" >> /var/log/audit/events.log; sleep 5; done
   ```
2. A **native sidecar** container `shipper` (it starts before `writer` and keeps running for the whole life of the Pod) which runs:
   ```
   touch /var/log/audit/events.log; tail -f /var/log/audit/events.log
   ```
3. Both share one `emptyDir` volume mounted at `/var/log/audit`

`kubectl logs` of `shipper` must show the events written by `writer`.

<details>
<summary>Hint</summary>

A native sidecar is an entry in `initContainers` with `restartPolicy: Always`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: audit-trail, namespace: g-logging}
spec:
  replicas: 1
  selector: {matchLabels: {app: audit-trail}}
  template:
    metadata: {labels: {app: audit-trail}}
    spec:
      terminationGracePeriodSeconds: 2
      initContainers:
        - name: shipper
          image: busybox:1.36
          restartPolicy: Always
          command: [sh, -c, 'touch /var/log/audit/events.log; tail -f /var/log/audit/events.log']
          volumeMounts: [{name: logs, mountPath: /var/log/audit}]
      containers:
        - name: writer
          image: busybox:1.36
          command: [sh, -c, 'mkdir -p /var/log/audit; while true; do echo "audit event" >> /var/log/audit/events.log; sleep 5; done']
          volumeMounts: [{name: logs, mountPath: /var/log/audit}]
      volumes: [{name: logs, emptyDir: {}}]
EOF
kubectl -n g-logging rollout status deployment audit-trail --timeout=180s
```

</details>
