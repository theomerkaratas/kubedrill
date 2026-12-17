# openssl: which key belongs to this certificate?

`/course/ct15` contains `server.crt` and three keys: `one.key`, `two.key`, `three.key`. Only one belongs to the certificate. Write its **file name** into `/course/ct15/answer.txt`.

<details>
<summary>Hint 1</summary>

Print the public key of the certificate, then of each key.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/ct15
openssl x509 -in server.crt -noout -pubkey
for k in one two three; do echo "== $k.key"; openssl pkey -in $k.key -pubout; done
echo two.key > answer.txt
```

When a server refuses to start with `private key does not match public key`, this is the check to run.

</details>
