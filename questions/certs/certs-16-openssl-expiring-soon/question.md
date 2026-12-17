# openssl: which one expires this week?

`/course/ct16` contains `web.crt`, `api.crt` and `db.crt`. One of them expires **within the next 7 days**. Write its file name into `/course/ct16/answer.txt`.

<details>
<summary>Hint 1</summary>

Run `-checkend 604800` on each, or read `-enddate`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/ct16
for f in web api db; do echo "$f: $(openssl x509 -in $f.crt -noout -enddate)"; openssl x509 -in $f.crt -noout -checkend 604800 || true; done
echo api.crt > answer.txt
```

`-checkend` also sets the exit code, so it works directly in a monitoring script.

</details>
