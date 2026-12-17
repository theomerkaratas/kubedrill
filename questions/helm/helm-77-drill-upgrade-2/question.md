# Drill: Upgrade a release (2/5)

Release `app` is installed in Namespace `drhem77` from `/course/drhem77/chart`. Upgrade it so that the value `message` is `maintenance`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
helm upgrade app /course/drhem77/chart -n drhem77 --set message=maintenance
```

Try the next repetition without looking at the solution.

</details>
