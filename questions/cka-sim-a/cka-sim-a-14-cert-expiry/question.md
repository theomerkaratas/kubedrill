# Certificate expiry

1. Check with `openssl` how long the certificate `/etc/kubernetes/pki/apiserver.crt` is valid. Write the expiration date, as openssl prints it, into `/course/sim-a/14/expiration`. Confirm that kubeadm reports the same date
2. Write the kubeadm command that would renew this certificate into `/course/sim-a/14/renew.sh`. Don't run it

<details>
<summary>Hint</summary>

`openssl x509 -noout -enddate`, and `kubeadm certs --help`.

</details>

<details>
<summary>Show solution</summary>

```bash
openssl x509 -noout -enddate -in /etc/kubernetes/pki/apiserver.crt | cut -d= -f2 > /course/sim-a/14/expiration
kubeadm certs check-expiration
echo 'kubeadm certs renew apiserver' > /course/sim-a/14/renew.sh
```

</details>
