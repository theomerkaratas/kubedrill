# Where does etcd listen?

Write the value of `--listen-client-urls` of this cluster's etcd to `/course/etcd/36/urls.txt`.

<details>
<summary>Hint</summary>

`grep` the manifest.

</details>

<details>
<summary>Show solution</summary>

```bash
grep -- --listen-client-urls /etc/kubernetes/manifests/etcd.yaml | cut -d= -f2 > /course/etcd/36/urls.txt
```

</details>
