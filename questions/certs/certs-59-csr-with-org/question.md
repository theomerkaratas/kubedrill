# A request with a group

Create a private key `/course/certs/59/deniz.key` and a signing request `/course/certs/59/deniz.csr` for user `deniz` in group `auditors`.

<details>
<summary>Hint</summary>

`-subj "/CN=.../O=..."`

</details>

<details>
<summary>Show solution</summary>

```bash
openssl req -new -newkey rsa:2048 -nodes -keyout /course/certs/59/deniz.key -out /course/certs/59/deniz.csr -subj "/CN=deniz/O=auditors"
```

</details>
