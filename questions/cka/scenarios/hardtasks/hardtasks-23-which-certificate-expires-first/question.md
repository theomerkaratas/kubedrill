# Which certificate expires first

`/course/hard/23/certs` contains the serving certificates of five internal services.

1. Write the file name of the certificate that expires **first** into `/course/hard/23/first`
2. Write the file names of all certificates that expire within the next **30 days** into `/course/hard/23/renew`, one per line

<details>
<summary>Hint</summary>

Loop over the files with `openssl x509`. 30 days are 2592000 seconds.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/hard/23/certs
for f in *.crt; do echo "$(date -d "$(openssl x509 -in $f -noout -enddate | cut -d= -f2)" +%s) $f"; done | sort -n | head -1 | cut -d' ' -f2 > /course/hard/23/first
for f in *.crt; do openssl x509 -in $f -noout -checkend 2592000 >/dev/null || echo $f; done > /course/hard/23/renew
```

</details>
