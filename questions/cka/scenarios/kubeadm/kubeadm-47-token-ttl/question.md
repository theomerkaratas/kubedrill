# A token for two hours

Create a bootstrap token `kd4711.0123456789abcdef` which is valid for `2h` and has the description `contractor`.

<details>
<summary>Hint</summary>

`kubeadm token create <token> --ttl ... --description ...`

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm token create kd4711.0123456789abcdef --ttl 2h --description contractor
```

</details>
