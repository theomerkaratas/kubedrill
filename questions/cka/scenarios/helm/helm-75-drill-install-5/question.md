# Drill: Install a chart with a value (5/5)

Install the chart in `/course/drhem75/chart` as release `blog` in Namespace `drhem75`, with `replicas` set to `3`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
helm install blog /course/drhem75/chart -n drhem75 --set replicas=3
```

Try the next repetition without looking at the solution.

</details>
