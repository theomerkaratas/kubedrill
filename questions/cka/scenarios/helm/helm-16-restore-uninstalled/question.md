# Undo an uninstall

A colleague uninstalled Release `atlas-ui` from Namespace `team-atlas` by mistake. Luckily they always uninstall with `--keep-history`.

1. Find the uninstalled Release and look at its history
2. Restore the Release exactly as it was right before it was uninstalled
3. Do not install it from scratch. The existing history must be kept

<details>
<summary>Hint 1</summary>

Because the history was kept, the Release is not really gone. It is just hidden from a normal `helm list`.

</details>

<details>
<summary>Hint 2</summary>

`helm list -n team-atlas --uninstalled`, `helm history`, then `helm rollback` to the last revision.

</details>

<details>
<summary>Show solution</summary>

```bash
helm list -n team-atlas                 # empty
helm list -n team-atlas --uninstalled
helm history atlas-ui -n team-atlas     # revision 2 was the last one

helm rollback atlas-ui 2 -n team-atlas --wait

helm history atlas-ui -n team-atlas
helm get values atlas-ui -n team-atlas
```

With `--keep-history` Helm deletes the resources but keeps the Release records, so `helm rollback` can bring the Release back. After a normal `helm uninstall` this is not possible.

</details>
