# Drill: Key, request, certificate (5/5)

`/course/drces35` contains a CA (`ca.crt`, `ca.key`). Create `emre.key` and a certificate `emre.crt` with Common Name `emre`, signed by that CA, in the same directory.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/drces35
openssl genrsa -out emre.key 2048
openssl req -new -key emre.key -subj "/CN=emre" -out emre.csr
openssl x509 -req -in emre.csr -CA ca.crt -CAkey ca.key -CAcreateserial -days 90 -out emre.crt
```

Try the next repetition without looking at the solution.

</details>
