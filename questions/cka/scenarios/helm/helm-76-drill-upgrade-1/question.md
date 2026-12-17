# Drill: Upgrade a release (1/5)

Release `app` is installed in Namespace `drhem76` from `/course/drhem76/chart`. Upgrade it so that the value `message` is `welcome`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
helm upgrade app /course/drhem76/chart -n drhem76 --set message=welcome
```

Try the next repetition without looking at the solution.

</details>
