# CronJob with limits on history

Create CronJob `nightly-report` in Namespace `wx-reports`: image `busybox:1.36`, command `echo report`, every day at `02:30`. Runs must never overlap, keep `2` successful and `4` failed Jobs, and a run that takes longer than `120` seconds must be terminated.

<details>
<summary>Hint</summary>

`concurrencyPolicy`, the two history limits, and `activeDeadlineSeconds` on the Job spec.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: batch/v1
kind: CronJob
metadata: {name: nightly-report, namespace: wx-reports}
spec:
  schedule: "30 2 * * *"
  concurrencyPolicy: Forbid
  successfulJobsHistoryLimit: 2
  failedJobsHistoryLimit: 4
  jobTemplate:
    spec:
      activeDeadlineSeconds: 120
      template:
        spec:
          restartPolicy: Never
          containers:
            - {name: report, image: "busybox:1.36", command: [echo, report]}
EOF
```

</details>
