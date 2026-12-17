# Add a user with a token

You work on the file `/course/kc05/config`. It is a copy, so you cannot break anything. Pass it to every command with `--kubeconfig /course/kc05/config`.

Add a user `ci-bot` that authenticates with the token `practice-token-123`.

<details>
<summary>Hint 1</summary>

`set-credentials ci-bot --token=...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl --kubeconfig /course/kc05/config config set-credentials ci-bot --token=practice-token-123
```

A user entry alone is unused. A context has to pair it with a cluster.

</details>
