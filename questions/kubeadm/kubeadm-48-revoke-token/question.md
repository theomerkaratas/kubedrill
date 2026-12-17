# Revoke a leaked token

The bootstrap token with id `kd9902` was posted in a chat. Revoke it. Token `kd9903` is in use and must keep working.

<details>
<summary>Hint</summary>

`kubeadm token list`, `kubeadm token delete`

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm token delete kd9902
```

</details>
