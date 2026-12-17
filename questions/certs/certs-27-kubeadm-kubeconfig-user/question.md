# kubeadm: a kubeconfig for a new colleague

`/course/ct27/pki` contains a CA and `/course/ct27/cfg.yaml` is a kubeadm config pointing at it. Create the kubeconfig `/course/ct27/lena.conf` for user `lena` in group `auditors`.

<details>
<summary>Hint 1</summary>

The command is in the lesson. Add `> lena.conf`.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/ct27
kubeadm kubeconfig user --client-name lena --org auditors --config cfg.yaml > lena.conf
awk '/client-certificate-data/{print $2}' lena.conf | base64 -d | openssl x509 -noout -subject
```

The last line shows how to check who any kubeconfig makes you. What lena is *allowed* to do is still decided by RBAC.

</details>
