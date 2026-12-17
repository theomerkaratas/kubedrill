# openssl: create your own CA

In `/course/ct11` create a CA: a 2048 bit key `ca.key` and a **self-signed** certificate `ca.crt` with Common Name `practice-ca`, valid for 365 days.

<details>
<summary>Hint 1</summary>

Run the two commands from the lesson and change the name.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/ct11
openssl genrsa -out ca.key 2048
openssl req -x509 -new -key ca.key -subj "/CN=practice-ca" -days 365 -out ca.crt
openssl x509 -in ca.crt -noout -subject -issuer
```

In the last command, subject and issuer are the same. That is what self-signed means. `/etc/kubernetes/pki/ca.crt` looks exactly like this.

</details>
