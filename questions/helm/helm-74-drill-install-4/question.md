# Drill: Install a chart with a value (4/5)

Install the chart in `/course/drhem74/chart` as release `docs` in Namespace `drhem74`, with `replicas` set to `2`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
helm install docs /course/drhem74/chart -n drhem74 --set replicas=2
```

Try the next repetition without looking at the solution.

</details>
