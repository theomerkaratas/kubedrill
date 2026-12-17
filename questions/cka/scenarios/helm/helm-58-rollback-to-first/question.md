# Go back three versions

Release `app` is installed in Namespace `hz58` from the chart in `/course/hz58/chart`. It has been upgraded several times. Return it to the state of **revision 1**.

<details>
<summary>Hint 1</summary>

`helm history`, then `helm rollback` with a number.

</details>

<details>
<summary>Show solution</summary>

```bash
helm rollback app 1 -n hz58
```

A rollback does not delete history. It creates a new revision with the old content.

</details>
