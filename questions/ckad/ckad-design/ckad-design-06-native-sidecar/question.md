# Let a Job finish with a sidecar

In Namespace `ckad-native-sidecar` create a Job `export` that completes once. Its Pod has:

- a main container `main` (`busybox:1.36`) that runs `sh -c 'echo exporting; sleep 5'`
- a native sidecar `heartbeat` (`busybox:1.36`) that runs `sh -c 'while true; do echo alive; sleep 2; done'`

The Job must reach `Complete`.

<details>
<summary>Hint 1</summary>

The sidecar goes under `initContainers`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: batch/v1
kind: Job
metadata:
  name: export
  namespace: ckad-native-sidecar
spec:
  template:
    spec:
      restartPolicy: Never
      initContainers:
        - name: heartbeat
          image: busybox:1.36
          restartPolicy: Always
          command: ["sh", "-c", "while true; do echo alive; sleep 2; done"]
      containers:
        - name: main
          image: busybox:1.36
          command: ["sh", "-c", "echo exporting; sleep 5"]
EOF
```

</details>
