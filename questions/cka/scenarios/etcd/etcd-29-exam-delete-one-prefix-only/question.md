# Delete one prefix only

This task uses `etcd-lab`, a separate etcd on the control plane at `http://127.0.0.1:23790` (no certificates). The etcd of the cluster is not touched.

A test run left keys below `/loadtest/`. Delete all of them, and nothing else.

<details>
<summary>Hint</summary>

`etcdctl del --prefix`

</details>

<details>
<summary>Show solution</summary>

```bash
etcdctl --endpoints=http://127.0.0.1:23790 del /loadtest/ --prefix
```

</details>
