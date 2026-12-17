# Drill: Create a CronJob (2/5)

In Namespace `drwos22` create a CronJob `hourly` with image `busybox:1.36` that runs `date` **at minute 0 of every hour**.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drwos22 create cronjob hourly --image=busybox:1.36 --schedule="0 * * * *" -- date
```

Try the next repetition without looking at the solution.

</details>
