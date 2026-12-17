# A Job that may not run forever

Create a Job `report` in Namespace `wl13` (image `busybox:1.36`, command `echo done`) that retries at most `2` times and is stopped after `120` seconds.

<details>
<summary>Hint 1</summary>

Generate it with `kubectl create job --dry-run=client -o yaml` and add the two fields under `spec`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: batch/v1
kind: Job
metadata: {name: report, namespace: wl13}
spec:
  backoffLimit: 2
  activeDeadlineSeconds: 120
  template:
    spec:
      restartPolicy: Never
      containers: [{name: report, image: "busybox:1.36", command: [echo, done]}]
EOF
```

Both fields belong to the Job spec, not to the Pod template.

</details>
