# Drill: Install a chart with a value (1/5)

Install the chart in `/course/drhem71/chart` as release `web` in Namespace `drhem71`, with `replicas` set to `2`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
helm install web /course/drhem71/chart -n drhem71 --set replicas=2
```

Try the next repetition without looking at the solution.

</details>
