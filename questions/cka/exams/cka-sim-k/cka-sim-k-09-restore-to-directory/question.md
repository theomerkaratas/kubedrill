# Restore an etcd snapshot

An etcd snapshot is stored on the control plane at `/course/sim-k/9/backup.db`. Restore it on that node, with `/course/sim-k/9/default.etcd` as the data directory.

You only need to restore the files. Don't point any running etcd at them.

<details>
<summary>Hint</summary>

`etcdutl snapshot restore --help`

</details>

<details>
<summary>Show solution</summary>

```bash
etcdutl snapshot restore /course/sim-k/9/backup.db --data-dir /course/sim-k/9/default.etcd
```

</details>
