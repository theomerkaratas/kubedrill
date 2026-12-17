# Drill: Create a CronJob (5/5)

In Namespace `drwos25` create a CronJob `monthly` with image `busybox:1.36` that runs `date` **on the 1st of every month at midnight**.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drwos25 create cronjob monthly --image=busybox:1.36 --schedule="0 0 1 * *" -- date
```

Try the next repetition without looking at the solution.

</details>
