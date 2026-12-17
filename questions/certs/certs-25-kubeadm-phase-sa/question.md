# kubeadm: the ServiceAccount keys

You work in `/course/ct25`, so the certificates of the running cluster are not touched.

Use kubeadm to create **only** the ServiceAccount key pair in `/course/ct25/pki`.

<details>
<summary>Hint 1</summary>

Look for `sa` in `kubeadm init phase certs --help`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm init phase certs sa --cert-dir /course/ct25/pki --kubernetes-version v1.35.0
ls /course/ct25/pki
```

On a cluster with several control planes these two files must be identical on all of them, or a token signed by one is rejected by another.

</details>
