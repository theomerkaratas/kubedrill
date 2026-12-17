# Which key belongs to it?

`/course/certs/56` contains `site.crt` and three keys `a.key`, `b.key`, `c.key`. Exactly one belongs to the certificate. Write its file name to `/course/certs/56/answer.txt`.

<details>
<summary>Hint</summary>

Compare `openssl x509 -noout -pubkey` with `openssl pkey -pubout`.

</details>

<details>
<summary>Show solution</summary>

```bash
for k in a b c; do [ "$(openssl pkey -in /course/certs/56/$k.key -pubout)" = "$(openssl x509 -in /course/certs/56/site.crt -noout -pubkey)" ] && echo $k.key > /course/certs/56/answer.txt; done
```

</details>
