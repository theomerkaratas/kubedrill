# Drill: Key, request, certificate (3/5)

`/course/drces33` contains a CA (`ca.crt`, `ca.key`). Create `chen.key` and a certificate `chen.crt` with Common Name `chen`, signed by that CA, in the same directory.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/drces33
openssl genrsa -out chen.key 2048
openssl req -new -key chen.key -subj "/CN=chen" -out chen.csr
openssl x509 -req -in chen.csr -CA ca.crt -CAkey ca.key -CAcreateserial -days 90 -out chen.crt
```

Try the next repetition without looking at the solution.

</details>
