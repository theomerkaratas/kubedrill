# Collect the errors from a log

Pod `importer` in Namespace `i-import` writes a mixed log. Save all log lines which **start with** the string `ERROR` into `/course/sim-i/8/errors.log`.

<details>
<summary>Hint</summary>

`kubectl logs ... | grep` with an anchored pattern.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n i-import logs importer | grep '^ERROR' > /course/sim-i/8/errors.log
```

</details>
