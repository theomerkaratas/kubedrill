# A CronJob with five problems

CronJob `report` in Namespace `harder-06` does not behave. It should:

- run every 10 minutes, and not be suspended
- never run two Jobs at the same time
- keep the last 2 successful and the last 1 failed Jobs
- remove the Pods of a finished Job after 5 minutes
- run as ServiceAccount `reporter`

Then start one run right now as Job `report-now` and make sure it completes.

**Constraints**
- Edit the CronJob: do **not** delete it

<details>
<summary>Hint</summary>

Everything is a field of the CronJob (the Job template has its own `ttlSecondsAfterFinished`). `kubectl create job --from=cronjob/report`.

</details>

<details>
<summary>Show solution</summary>

```bash
n="kubectl -n harder-06"
$n patch cronjob report --type=merge -p '{"spec":{"schedule":"*/10 * * * *","suspend":false,"concurrencyPolicy":"Forbid","successfulJobsHistoryLimit":2,"failedJobsHistoryLimit":1,"jobTemplate":{"spec":{"ttlSecondsAfterFinished":300,"template":{"spec":{"serviceAccountName":"reporter"}}}}}}'
$n create job report-now --from=cronjob/report
$n wait --for=condition=complete job/report-now --timeout=120s
```

</details>
