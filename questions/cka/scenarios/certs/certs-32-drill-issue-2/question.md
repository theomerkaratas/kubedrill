# Drill: Key, request, certificate (2/5)

`/course/drces32` contains a CA (`ca.crt`, `ca.key`). Create `bruno.key` and a certificate `bruno.crt` with Common Name `bruno`, signed by that CA, in the same directory.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/drces32
openssl genrsa -out bruno.key 2048
openssl req -new -key bruno.key -subj "/CN=bruno" -out bruno.csr
openssl x509 -req -in bruno.csr -CA ca.crt -CAkey ca.key -CAcreateserial -days 90 -out bruno.crt
```

Try the next repetition without looking at the solution.

</details>
