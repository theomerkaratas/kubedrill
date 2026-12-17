# etcd facts

Find out the following about the etcd that runs on this control plane, and write it into `/course/sim-b/8/etcd.txt`:

- the location of the server private key
- the expiration date of the server certificate, as openssl prints it
- whether client certificate authentication is enabled (`yes` or `no`)

<details>
<summary>Hint</summary>

etcd is a static Pod. Its manifest has all the paths.

</details>

<details>
<summary>Show solution</summary>

```bash
grep -E 'key-file|cert-file|client-cert-auth' /etc/kubernetes/manifests/etcd.yaml
{
  echo "key: /etc/kubernetes/pki/etcd/server.key"
  echo "expires: $(openssl x509 -noout -enddate -in /etc/kubernetes/pki/etcd/server.crt | cut -d= -f2)"
  echo "client certificate authentication: yes"
} > /course/sim-b/8/etcd.txt
```

</details>
