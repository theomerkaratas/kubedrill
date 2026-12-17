# Uninstall, but keep the history

Uninstall release `app` from Namespace `hx54`, but make sure `helm history app -n hx54` still works afterwards.

<details>
<summary>Hint 1</summary>

`helm uninstall --help`

</details>

<details>
<summary>Show solution</summary>

```bash
helm uninstall app -n hx54 --keep-history
```

The Deployment is gone, but the release Secret is still there with status `uninstalled`.

</details>
