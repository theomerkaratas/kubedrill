# Schedule a CronJob

In Namespace `ckad-cronjob` create a CronJob `cleanup` that:

- runs every 15 minutes
- uses image `busybox:1.36` and runs `date`
- never starts a run while the previous one is still running
- keeps the last **2** successful and the last **1** failed Job

<details>
<summary>Hint 1</summary>

`kubectl create cronjob` sets the image, schedule and command. The rest is a `kubectl patch` away.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ckad-cronjob create cronjob cleanup --image=busybox:1.36 --schedule='*/15 * * * *' -- date
kubectl -n ckad-cronjob patch cronjob cleanup -p '{"spec":{"concurrencyPolicy":"Forbid","successfulJobsHistoryLimit":2,"failedJobsHistoryLimit":1}}'
```

</details>
