# A kubeconfig user with a token

Add user `ci` with bearer token `abc123def` to `/course/kubeconfig/39/config`, and a context `ci` that uses it with cluster `lab`.

<details>
<summary>Hint</summary>

`set-credentials --token` and `set-context --user`

</details>

<details>
<summary>Show solution</summary>

```bash
k="kubectl config --kubeconfig /course/kubeconfig/39/config"
$k set-credentials ci --token=abc123def
$k set-context ci --cluster=lab --user=ci
```

</details>
