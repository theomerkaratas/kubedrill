# Which etcd is this cluster running?

Write the **full image reference** that etcd runs with into `/course/et11/image.txt`.

<details>
<summary>Hint 1</summary>

Look for `image:` in the manifest.

</details>

<details>
<summary>Show solution</summary>

```bash
awk '$1=="image:"{print $2; exit}' /etc/kubernetes/manifests/etcd.yaml > /course/et11/image.txt
```

Before an upgrade or a restore, knowing the etcd version matters.

</details>
