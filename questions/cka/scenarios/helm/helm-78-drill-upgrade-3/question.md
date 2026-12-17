# Drill: Upgrade a release (3/5)

Release `app` is installed in Namespace `drhem78` from `/course/drhem78/chart`. Upgrade it so that the value `message` is `closed`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
helm upgrade app /course/drhem78/chart -n drhem78 --set message=closed
```

Try the next repetition without looking at the solution.

</details>
