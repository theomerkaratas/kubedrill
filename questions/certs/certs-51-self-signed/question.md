# A self-signed certificate

Create a self-signed certificate for `CN=intranet.kubedrill.local`, valid `30` days: key `/course/certs/51/tls.key`, certificate `/course/certs/51/tls.crt`.

<details>
<summary>Hint</summary>

`-x509 -newkey rsa:2048 -nodes -subj /CN=... -days ...`

</details>

<details>
<summary>Show solution</summary>

```bash
openssl req -x509 -newkey rsa:2048 -nodes -keyout /course/certs/51/tls.key -out /course/certs/51/tls.crt -subj /CN=intranet.kubedrill.local -days 30
```

</details>
