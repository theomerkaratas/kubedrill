# Drill: Create a CronJob (3/5)

In Namespace `drwos23` create a CronJob `nightly` with image `busybox:1.36` that runs `date` **every day at 02:30**.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drwos23 create cronjob nightly --image=busybox:1.36 --schedule="30 2 * * *" -- date
```

Try the next repetition without looking at the solution.

</details>
