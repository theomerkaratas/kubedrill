# Drill: Key, request, certificate (4/5)

`/course/drces34` contains a CA (`ca.crt`, `ca.key`). Create `dalia.key` and a certificate `dalia.crt` with Common Name `dalia`, signed by that CA, in the same directory.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/drces34
openssl genrsa -out dalia.key 2048
openssl req -new -key dalia.key -subj "/CN=dalia" -out dalia.csr
openssl x509 -req -in dalia.csr -CA ca.crt -CAkey ca.key -CAcreateserial -days 90 -out dalia.crt
```

Try the next repetition without looking at the solution.

</details>
