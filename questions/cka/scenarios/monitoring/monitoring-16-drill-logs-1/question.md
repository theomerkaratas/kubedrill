# Drill: Save the logs of a Pod (1/5)

In Namespace `drmog16` Pod `importer` is running. Save its logs to `/course/drmog16/importer.log`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drmog16 logs importer > /course/drmog16/importer.log
```

Try the next repetition without looking at the solution.

</details>
