# kubeadm: recreate a lost admin.conf

Generate a new `admin.conf` for this cluster into the directory `/course/ct28/out`, using the CA in `/etc/kubernetes/pki`. Leave the real `/etc/kubernetes/admin.conf` alone.

<details>
<summary>Hint 1</summary>

You need `--cert-dir`, `--kubeconfig-dir` and `--kubernetes-version v1.35.0`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm init phase kubeconfig admin --cert-dir /etc/kubernetes/pki --kubeconfig-dir /course/ct28/out --kubernetes-version v1.35.0
ls /course/ct28/out
```

This also explains why `ca.key` is the most valuable file on a control plane: whoever has it can do the same.

</details>
