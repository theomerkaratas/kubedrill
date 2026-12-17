# mvcc: database space exceeded

An application stored a large value over and over again. etcd reached its size limit and now rejects every write:

```bash
etcdctl --endpoints=http://127.0.0.1:23790 put /app/test hello
```

This exercise uses `etcd-lab`, a separate etcd on the control plane at `http://127.0.0.1:23790`. **The etcd of the cluster is not involved.**

Make etcd accept writes again, **without** deleting the data directory, losing key `/app/owner` or raising the quota.

<details>
<summary>Hint 1</summary>

etcd keeps every old revision of every key until it is compacted. See `etcdctl alarm list` and `etcdctl endpoint status -w table`.

</details>

<details>
<summary>Hint 2</summary>

Four steps: get the current revision, `compact` up to it, `defrag` to give the space back, then `alarm disarm`.

</details>

<details>
<summary>Show solution</summary>

```bash
export ETCDCTL_ENDPOINTS=http://127.0.0.1:23790
etcdctl alarm list

REV=$(etcdctl endpoint status -w json | grep -o '"revision":[0-9]*' | head -1 | cut -d: -f2)
etcdctl compact $REV
etcdctl defrag
etcdctl alarm disarm

etcdctl put /app/test hello
```

Compacting marks the old revisions as free, defragmenting shrinks the file. The alarm does not clear by itself even after both, it has to be disarmed.

</details>
