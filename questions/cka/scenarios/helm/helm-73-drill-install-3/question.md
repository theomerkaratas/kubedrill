# Drill: Install a chart with a value (3/5)

Install the chart in `/course/drhem73/chart` as release `shop` in Namespace `drhem73`, with `replicas` set to `4`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
helm install shop /course/drhem73/chart -n drhem73 --set replicas=4
```

Try the next repetition without looking at the solution.

</details>
