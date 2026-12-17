# Drill: Save the logs of a Pod (5/5)

In Namespace `drmog20` Pod `cleaner` is running. Save its logs to `/course/drmog20/cleaner.log`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drmog20 logs cleaner > /course/drmog20/cleaner.log
```

Try the next repetition without looking at the solution.

</details>
