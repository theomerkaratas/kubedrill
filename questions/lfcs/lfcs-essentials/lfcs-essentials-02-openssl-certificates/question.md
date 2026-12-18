# Read a certificate and create a self-signed one

In `/srv/lfcs-tls`:

- Write the common name (CN) of `given.crt`, only the name, to `/root/lfcs-cn.txt`
- Create the private key `server.key` and a self-signed certificate `server.crt` for the common name `www.lfcs.test`, valid for 365 days, with the subject alternative name `DNS:www.lfcs.test`, using a 2048 bit RSA key
- The private key must only be readable by its owner

<details>
<summary>Hint</summary>

`openssl req -x509 -newkey rsa:2048 -nodes -keyout ... -out ... -days ... -subj ... -addext ...`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /srv/lfcs-tls
openssl x509 -in given.crt -noout -subject
openssl x509 -in given.crt -noout -subject -nameopt multiline | awk '/commonName/{print $3}' > /root/lfcs-cn.txt
openssl req -x509 -newkey rsa:2048 -nodes -keyout server.key -out server.crt \
  -days 365 -subj '/CN=www.lfcs.test' -addext 'subjectAltName=DNS:www.lfcs.test'
chmod 600 server.key
openssl x509 -in server.crt -noout -subject -dates -ext subjectAltName
```

</details>
