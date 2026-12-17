# Uninstall but keep the history

Uninstall release `trial` from Namespace `helm-110`, but keep its history, so that `helm history` still works for it.

<details>
<summary>Hint</summary>

`helm uninstall --help`

</details>

<details>
<summary>Show solution</summary>

```bash
helm uninstall trial -n helm-110 --keep-history
```

</details>
