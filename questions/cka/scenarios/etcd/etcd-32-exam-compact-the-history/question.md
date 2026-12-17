# Compact the history

This task uses `etcd-lab`, a separate etcd on the control plane at `http://127.0.0.1:23790` (no certificates). The etcd of the cluster is not touched.

Compact the history of this etcd up to its **current** revision, so that older revisions can no longer be read.

<details>
<summary>Hint</summary>

The current revision is in `get ... -w json`.

</details>

<details>
<summary>Show solution</summary>

```bash
rev=$(etcdctl --endpoints=http://127.0.0.1:23790 get x -w json | grep -o '"revision":[0-9]*' | cut -d: -f2)
etcdctl --endpoints=http://127.0.0.1:23790 compact $rev
```

</details>
