# Uninstall but keep history

Release `old-portal` in Namespace `hx-legacy` must be uninstalled, but the team wants to be able to inspect its history and restore it later. Uninstall it accordingly.

<details>
<summary>Hint</summary>

Read the flags of `helm uninstall`.

</details>

<details>
<summary>Show solution</summary>

```bash
helm uninstall old-portal -n hx-legacy --keep-history
```

</details>
