# Which certificate expires first

There are three certificates in `/course/certs-45`. Write the file name of the one that **expires first** to `/course/certs-45/first`.

<details>
<summary>Hint</summary>

`openssl x509 -noout -enddate`

</details>

<details>
<summary>Show solution</summary>

```bash
for f in /course/certs-45/*.crt; do [ $f = /course/certs-45/ca.crt ] && continue; echo "$(date -d "$(openssl x509 -noout -enddate -in $f | cut -d= -f2)" +%s) $(basename $f)"; done | sort -n | awk 'NR==1{print $2}' > /course/certs-45/first
```

</details>
