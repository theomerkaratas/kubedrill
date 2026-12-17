# Restore next to the original

Restore the snapshot `/course/etcd/42/night.db` into the new data directory `/course/etcd/42/restored`. Do not touch the running etcd.

<details>
<summary>Hint</summary>

`etcdutl snapshot restore --data-dir`

</details>

<details>
<summary>Show solution</summary>

```bash
etcdutl snapshot restore /course/etcd/42/night.db --data-dir /course/etcd/42/restored
```

</details>
