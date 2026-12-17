# Drill: Create a CronJob (1/5)

In Namespace `drwos21` create a CronJob `ping` with image `busybox:1.36` that runs `date` **every 5 minutes**.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drwos21 create cronjob ping --image=busybox:1.36 --schedule="*/5 * * * *" -- date
```

Try the next repetition without looking at the solution.

</details>
