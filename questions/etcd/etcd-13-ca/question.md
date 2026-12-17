# Which CA does etcd trust?

Write the path of the CA file that etcd uses to verify **clients** (not peers) into `/course/et13/ca.txt`.

<details>
<summary>Hint 1</summary>

The flag is `--trusted-ca-file`. There is also a `--peer-` variant, which is not the one.

</details>

<details>
<summary>Show solution</summary>

```bash
grep -- '- --trusted-ca-file=' /etc/kubernetes/manifests/etcd.yaml | cut -d= -f2 > /course/et13/ca.txt
```

etcd has its own CA, separate from the Kubernetes CA in `/etc/kubernetes/pki/ca.crt`.

</details>
