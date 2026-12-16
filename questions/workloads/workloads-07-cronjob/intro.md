A **CronJob** creates a Job on a schedule.

```text
*/15 * * * *
  │  │ │ │ └ day of week
  │  │ │ └── month
  │  │ └──── day of month
  │  └────── hour
  └───────── minute            */15 = every 15 minutes
```

You don't have to wait for the schedule to test it: `kubectl create job NAME --from=cronjob/X`.
