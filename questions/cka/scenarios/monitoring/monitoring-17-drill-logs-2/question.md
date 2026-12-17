# Drill: Save the logs of a Pod (2/5)

In Namespace `drmog17` Pod `mailer` is running. Save its logs to `/course/drmog17/mailer.log`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n drmog17 logs mailer > /course/drmog17/mailer.log
```

Try the next repetition without looking at the solution.

</details>
