# Drill: Upgrade a release (5/5)

Release `app` is installed in Namespace `drhem80` from `/course/drhem80/chart`. Upgrade it so that the value `message` is `launch`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
helm upgrade app /course/drhem80/chart -n drhem80 --set message=launch
```

Try the next repetition without looking at the solution.

</details>
