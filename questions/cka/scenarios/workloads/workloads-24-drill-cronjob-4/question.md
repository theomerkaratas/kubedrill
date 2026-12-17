# Drill: Create a CronJob (4/5)

In Namespace `drwos24` create a CronJob `weekly` with image `busybox:1.36` that runs `date` **every Monday at 06:00**.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drwos24 create cronjob weekly --image=busybox:1.36 --schedule="0 6 * * 1" -- date
```

Try the next repetition without looking at the solution.

</details>
