# Who is this certificate for?

Secret `mystery-tls` in `certs-53` holds a certificate. Write its **Common Name** to `/course/certs/53/cn.txt`.

<details>
<summary>Hint</summary>

`base64 -d | openssl x509 -noout -subject`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n certs-53 get secret mystery-tls -o jsonpath='{.data.tls\.crt}' | base64 -d | openssl x509 -noout -subject -nameopt multiline | awk '/commonName/{print $3}' > /course/certs/53/cn.txt
```

</details>
