# Point a manifest at restored data

`/course/etcd/43/etcd.yaml` is a **copy** of the etcd manifest. Change it so that etcd would take its data from the host directory `/var/lib/etcd-restored`. The path inside the container stays as it is. Only the file is checked.

<details>
<summary>Hint</summary>

Look at `volumes`, not at the flags.

</details>

<details>
<summary>Show solution</summary>

```bash
sed -i 's|path: /var/lib/etcd$|path: /var/lib/etcd-restored|' /course/etcd/43/etcd.yaml
```

</details>
