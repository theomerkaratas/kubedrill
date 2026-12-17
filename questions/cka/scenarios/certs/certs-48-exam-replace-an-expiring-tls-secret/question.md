# Replace an expiring TLS Secret

Secret `web-tls` in Namespace `tls-web` holds a certificate that is about to expire. The renewed pair is in `/course/certs-48/new.crt` and `/course/certs-48/new.key`. Update the Secret so that it contains the new pair, keeping its name.

<details>
<summary>Hint</summary>

`kubectl create secret tls ... --dry-run=client -o yaml | kubectl apply -f -`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n tls-web create secret tls web-tls --cert=/course/certs-48/new.crt --key=/course/certs-48/new.key --dry-run=client -o yaml | kubectl apply -f -
```

</details>
