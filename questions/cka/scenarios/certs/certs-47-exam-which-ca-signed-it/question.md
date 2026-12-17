# Which CA signed it

`/course/certs-47` contains `ca.crt` and the certificates `one.crt` and `two.crt`. Only one of them was signed by `ca.crt`. Write its file name to `/course/certs-47/valid`.

<details>
<summary>Hint</summary>

`openssl verify -CAfile`

</details>

<details>
<summary>Show solution</summary>

```bash
for f in one two; do openssl verify -CAfile /course/certs-47/ca.crt /course/certs-47/$f.crt >/dev/null 2>&1 && echo $f.crt > /course/certs-47/valid; done; true
```

</details>
