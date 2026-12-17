# How big is this backup?

Somebody left `/course/etcd/38/old.db` behind. Save the output of the snapshot **status** command for it, as a table, to `/course/etcd/38/status.txt`.

<details>
<summary>Hint</summary>

`etcdutl snapshot status --write-out=table`

</details>

<details>
<summary>Show solution</summary>

```bash
etcdutl snapshot status /course/etcd/38/old.db --write-out=table > /course/etcd/38/status.txt
```

</details>
