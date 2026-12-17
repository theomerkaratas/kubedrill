# A CronJob with its own permissions

In Namespace `team-corvus`:

1. Create ServiceAccount `janitor`
2. Allow it to `list` and `delete` **jobs** in this Namespace only (Role and RoleBinding named `janitor`)
3. Create CronJob `cleanup` with image `busybox:1.36`, command `echo cleaning`, running **every day at 03:30** as that ServiceAccount
4. It must never run two Jobs at the same time, and keep only the last 2 successful Jobs

<details>
<summary>Hint</summary>

`kubectl create cronjob ... --dry-run=client -o yaml`, then look up `concurrencyPolicy` and `successfulJobsHistoryLimit`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n team-corvus create serviceaccount janitor
kubectl -n team-corvus create role janitor --verb=list,delete --resource=jobs.batch
kubectl -n team-corvus create rolebinding janitor --role=janitor --serviceaccount=team-corvus:janitor
kubectl apply -f - <<'EOF'
apiVersion: batch/v1
kind: CronJob
metadata: {name: cleanup, namespace: team-corvus}
spec:
  schedule: "30 3 * * *"
  concurrencyPolicy: Forbid
  successfulJobsHistoryLimit: 2
  jobTemplate:
    spec:
      template:
        spec:
          serviceAccountName: janitor
          restartPolicy: OnFailure
          containers:
            - name: cleanup
              image: busybox:1.36
              command: [echo, cleaning]
EOF
```

</details>
