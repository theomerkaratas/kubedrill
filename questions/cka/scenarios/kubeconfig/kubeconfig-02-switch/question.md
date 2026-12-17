# Switch the context

You work on the file `/course/kc02/config`. It is a copy, so you cannot break anything. Pass it to every command with `--kubeconfig /course/kc02/config`.

Make `staging` the current context.

<details>
<summary>Hint 1</summary>

`use-context`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl --kubeconfig /course/kc02/config config use-context staging
```

All it does is change the `current-context` line in the file.

</details>
