# Drill: Save the logs of a Pod (3/5)

In Namespace `drmog18` Pod `indexer` is running. Save its logs to `/course/drmog18/indexer.log`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drmog18 logs indexer > /course/drmog18/indexer.log
```

Try the next repetition without looking at the solution.

</details>
