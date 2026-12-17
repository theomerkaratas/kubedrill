# A CronJob that cannot pile up

Create CronJob `db-prune` in Namespace `g-jobs`, image `busybox:1.36`, command `echo pruning`:

- runs every 15 minutes
- never starts while the previous run is still going
- a run is killed after `120` seconds
- a failing run is retried at most `2` times

<details>
<summary>Hint</summary>

Deadline and retries belong to the Job (`jobTemplate.spec`), concurrency to the CronJob.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: batch/v1
kind: CronJob
metadata: {name: db-prune, namespace: g-jobs}
spec:
  schedule: "*/15 * * * *"
  concurrencyPolicy: Forbid
  jobTemplate:
    spec:
      activeDeadlineSeconds: 120
      backoffLimit: 2
      template:
        spec:
          restartPolicy: Never
          containers:
            - name: prune
              image: busybox:1.36
              command: [echo, pruning]
EOF
```

</details>
