# Certificate expiry

1. Check with `openssl` how long the certificate `/etc/kubernetes/pki/front-proxy-client.crt` is valid. Write the expiration date, as openssl prints it, into `/course/sim-c/16/expiration`. Confirm that kubeadm reports the same date
2. Write the kubeadm command that would renew this certificate into `/course/sim-c/16/renew.sh`. Don't run it

<details>
<summary>Hint</summary>

`openssl x509 -noout -enddate`, and `kubeadm certs --help`.

</details>

<details>
<summary>Show solution</summary>

```bash
openssl x509 -noout -enddate -in /etc/kubernetes/pki/front-proxy-client.crt | cut -d= -f2 > /course/sim-c/16/expiration
kubeadm certs check-expiration
echo 'kubeadm certs renew front-proxy-client' > /course/sim-c/16/renew.sh
```

</details>
