# Does it verify?

`/course/certs/58` contains `ca.crt`, `one.crt` and `two.crt`. One of the two was **not** issued by this CA. Write its file name to `/course/certs/58/rogue.txt`.

<details>
<summary>Hint</summary>

`openssl verify -CAfile ca.crt <cert>`

</details>

<details>
<summary>Show solution</summary>

```bash
for c in one two; do openssl verify -CAfile /course/certs/58/ca.crt /course/certs/58/$c.crt >/dev/null 2>&1 || echo $c.crt > /course/certs/58/rogue.txt; done
```

</details>
