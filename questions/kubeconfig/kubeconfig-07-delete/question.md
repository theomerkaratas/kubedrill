# Clean out a dead context

You work on the file `/course/kc07/config`. It is a copy, so you cannot break anything. Pass it to every command with `--kubeconfig /course/kc07/config`.

Context `old` points at a cluster that no longer exists. Remove it, and leave the other contexts alone.

<details>
<summary>Hint 1</summary>

`delete-context`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl --kubeconfig /course/kc07/config config delete-context old
```

This removes only the context. Its cluster and user entries have their own delete commands.

</details>
