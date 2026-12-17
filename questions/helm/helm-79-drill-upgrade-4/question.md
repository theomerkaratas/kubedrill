# Drill: Upgrade a release (4/5)

Release `app` is installed in Namespace `drhem79` from `/course/drhem79/chart`. Upgrade it so that the value `message` is `beta`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
helm upgrade app /course/drhem79/chart -n drhem79 --set message=beta
```

Try the next repetition without looking at the solution.

</details>
