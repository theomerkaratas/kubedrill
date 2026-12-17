# Run a CronJob right now

CronJob `nightly` in Namespace `hard-reports` normally runs at 03:00. Finance needs today's numbers now.

1. Suspend the CronJob, so it does not also run on its own
2. Run it once immediately, as a Job named `nightly-manual`, from the CronJob's own template
3. Write the output of that run into `/course/hard/13/report.txt`

**Constraints**
- Do **not** change the schedule or the job template

<details>
<summary>Hint</summary>

`kubectl create job --help`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n hard-reports patch cronjob nightly -p '{"spec":{"suspend":true}}'
kubectl -n hard-reports create job nightly-manual --from=cronjob/nightly
kubectl -n hard-reports wait --for=condition=Complete job/nightly-manual --timeout=180s
kubectl -n hard-reports logs job/nightly-manual > /course/hard/13/report.txt
```

</details>
