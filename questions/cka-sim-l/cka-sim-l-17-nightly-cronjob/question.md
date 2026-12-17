# A CronJob that cleans up after itself

In Namespace `l-nightly`, create CronJob `tidy-up`:

- image `busybox:1.36`, command `echo tidying`
- runs every day at `02:30`
- a new run is **skipped** while the previous one is still running
- keep `2` successful and `4` failed Jobs

<details>
<summary>Hint</summary>

`kubectl create cronjob ... --dry-run=client -o yaml`, then add `concurrencyPolicy` and the two history limits.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: batch/v1
kind: CronJob
metadata: {name: tidy-up, namespace: l-nightly}
spec:
  schedule: "30 2 * * *"
  concurrencyPolicy: Forbid
  successfulJobsHistoryLimit: 2
  failedJobsHistoryLimit: 4
  jobTemplate:
    spec:
      template:
        spec:
          restartPolicy: OnFailure
          containers:
            - name: tidy
              image: busybox:1.36
              command: [echo, tidying]
EOF
```

</details>
