# Drill: Key, request, certificate (1/5)

`/course/drces31` contains a CA (`ca.crt`, `ca.key`). Create `alice.key` and a certificate `alice.crt` with Common Name `alice`, signed by that CA, in the same directory.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/drces31
openssl genrsa -out alice.key 2048
openssl req -new -key alice.key -subj "/CN=alice" -out alice.csr
openssl x509 -req -in alice.csr -CA ca.crt -CAkey ca.key -CAcreateserial -days 90 -out alice.crt
```

Try the next repetition without looking at the solution.

</details>
