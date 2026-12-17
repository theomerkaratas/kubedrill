# kubeadm: renew one certificate

`/course/ct26/pki` is a copy of a pki directory and `/course/ct26/cfg.yaml` is a kubeadm config pointing at it. Renew **only the apiserver certificate** of that copy.

Compare `openssl x509 -in /course/ct26/pki/apiserver.crt -noout -serial` before and after.

<details>
<summary>Hint 1</summary>

`kubeadm certs renew apiserver --config /course/ct26/cfg.yaml`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/ct26
openssl x509 -in pki/apiserver.crt -noout -serial
kubeadm certs renew apiserver --config cfg.yaml
openssl x509 -in pki/apiserver.crt -noout -serial
```

On a real control plane there is one more step: the API server has to be restarted, or it keeps serving the old certificate from memory.

</details>
