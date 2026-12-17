# openssl: what is the server really serving?

Connect to the API server on `127.0.0.1:6443` and save the certificate it presents to `/course/ct18/served.crt`. Do not copy the file from `/etc/kubernetes/pki`, get it over the network.

<details>
<summary>Hint 1</summary>

Pipe `openssl s_client -connect 127.0.0.1:6443 </dev/null` into `openssl x509`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/ct18
openssl s_client -connect 127.0.0.1:6443 </dev/null 2>/dev/null | openssl x509 -out served.crt
openssl x509 -in served.crt -noout -subject -enddate
```

After renewing a certificate, this tells you whether the component has actually loaded the new one or is still serving the old one from memory.

</details>
