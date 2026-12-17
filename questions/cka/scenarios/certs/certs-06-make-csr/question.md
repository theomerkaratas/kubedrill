# Create a key and a signing request

In `/course/ct06` create a private key `nina.key` and a signing request `nina.csr` for user `nina` in group `developers`.

<details>
<summary>Hint 1</summary>

The two commands are in the lesson.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/ct06
openssl genrsa -out nina.key 2048
openssl req -new -key nina.key -subj "/CN=nina/O=developers" -out nina.csr
```

The key never leaves your machine. Only the `.csr` is sent to be signed.

</details>
