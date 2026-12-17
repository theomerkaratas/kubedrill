# Drill: Install a chart with a value (2/5)

Install the chart in `/course/drhem72/chart` as release `api` in Namespace `drhem72`, with `replicas` set to `3`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
helm install api /course/drhem72/chart -n drhem72 --set replicas=3
```

Try the next repetition without looking at the solution.

</details>
