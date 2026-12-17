# Drill: Save the logs of a Pod (4/5)

In Namespace `drmog19` Pod `reporter` is running. Save its logs to `/course/drmog19/reporter.log`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drmog19 logs reporter > /course/drmog19/reporter.log
```

Try the next repetition without looking at the solution.

</details>
