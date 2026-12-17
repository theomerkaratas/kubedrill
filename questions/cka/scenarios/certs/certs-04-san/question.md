# Which names is the API server valid for?

The API server must be reachable from Pods under a name that starts with `kubernetes.default.svc.` Find that **full name** in the SANs of `/etc/kubernetes/pki/apiserver.crt` and write it into `/course/ct04/san.txt`.

<details>
<summary>Hint 1</summary>

`-noout -ext subjectAltName`

</details>

<details>
<summary>Show solution</summary>

```bash
openssl x509 -in /etc/kubernetes/pki/apiserver.crt -noout -ext subjectAltName
echo kubernetes.default.svc.cluster.local > /course/ct04/san.txt
```

Adding a load balancer in front of the API server later means adding its name here.

</details>
