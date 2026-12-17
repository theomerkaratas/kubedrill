# kubeadm: create the cluster CA

You work in `/course/ct22`, so the certificates of the running cluster are not touched.

Use kubeadm to create **only the cluster CA** (`ca.crt` and `ca.key`) in the directory `/course/ct22/pki`.

<details>
<summary>Hint 1</summary>

Add `--cert-dir /course/ct22/pki` (and `--kubernetes-version v1.35.0`, so kubeadm does not look up a version online).

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm init phase certs ca --cert-dir /course/ct22/pki --kubernetes-version v1.35.0
ls /course/ct22/pki
```

This is the first thing `kubeadm init` does on a new control plane. Everything else is signed by this file.

</details>
