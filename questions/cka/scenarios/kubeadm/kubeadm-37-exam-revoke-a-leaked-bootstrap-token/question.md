# Revoke a leaked bootstrap token

The bootstrap token with id `leak42` was posted in a chat channel. Revoke it. The token with id `keep42` belongs to another team and must keep working.

<details>
<summary>Hint</summary>

`kubeadm token list`

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm token delete leak42
```

</details>
