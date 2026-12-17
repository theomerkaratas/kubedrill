# openssl: which CA signed this?

`/course/ct17` contains `leaf.crt` and two CA certificates, `ca-old.crt` and `ca-new.crt`. Both CAs are called `company-ca`. Write the **file name of the CA that signed `leaf.crt`** into `/course/ct17/answer.txt`.

<details>
<summary>Hint 1</summary>

`-issuer` will not help you. Use `openssl verify`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/ct17
for c in ca-old.crt ca-new.crt; do echo "== $c"; openssl verify -CAfile $c leaf.crt || true; done
echo ca-new.crt > answer.txt
```

This is what a half finished CA rotation looks like: same name, new key, and `certificate signed by unknown authority` everywhere.

</details>
