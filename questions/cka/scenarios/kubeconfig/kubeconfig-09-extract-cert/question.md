# Get the certificate out of a kubeconfig

You work on the file `/course/kc09/config`. It is a copy, so you cannot break anything. Pass it to every command with `--kubeconfig /course/kc09/config`.

Save the client certificate of the first user in it, **decoded**, to `/course/kc09/client.crt`.

<details>
<summary>Hint 1</summary>

You need `--raw`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl --kubeconfig /course/kc09/config config view --raw -o jsonpath='{.users[0].user.client-certificate-data}' | base64 -d > /course/kc09/client.crt
```

Run `openssl x509 -noout -subject` on it and you will see who this file makes you.

</details>
