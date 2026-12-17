# Run the nightly job now

CronJob `report` in Namespace `hardtasks-35` only runs at night. Run it **now** as Job `report-now`, and save that Job's output to `/course/hardtasks/35/report.txt`.

<details>
<summary>Hint</summary>

`kubectl create job --from=cronjob/...`

</details>

<details>
<summary>Show solution</summary>

```bash
n="kubectl -n hardtasks-35"
$n create job report-now --from=cronjob/report
$n wait --for=condition=Complete job/report-now --timeout=180s
$n logs job/report-now > /course/hardtasks/35/report.txt
```

</details>
