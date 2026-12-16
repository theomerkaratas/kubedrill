# Your first request to the API server

You are on the control plane, and the API server listens on `https://127.0.0.1:6443`.

Using **curl**, request the path `/version` and save the response to `/course/api01/version.json`. This path needs no login.

<details>
<summary>Hint 1</summary>

`curl --cacert <file> <url>`

</details>

<details>
<summary>Hint 2</summary>

The CA is `/etc/kubernetes/pki/ca.crt`.

</details>

<details>
<summary>Show solution</summary>

```bash
curl -s --cacert /etc/kubernetes/pki/ca.crt https://127.0.0.1:6443/version > /course/api01/version.json
```

Add `-v` to see the TLS handshake and the HTTP request itself. `kubectl version -v=8` shows kubectl doing the same thing.

</details>
