# Which snapshot has the data

This task uses `etcd-lab`, a separate etcd on the control plane at `http://127.0.0.1:23790` (no certificates). The etcd of the cluster is not touched.

Three snapshots are in `/course/etcd-27`. Only one still contains the key `/billing/customers`. Restore **that** one into the new data directory `/var/lib/etcd-lab-recovered`. You don't need to start an etcd from it.

<details>
<summary>Hint</summary>

Restore each into a temporary directory, or read what `strings` shows.

</details>

<details>
<summary>Show solution</summary>

```bash
for f in /course/etcd-27/*.db; do grep -aq /billing/customers $f && good=$f; done
etcdutl snapshot restore $good --data-dir /var/lib/etcd-lab-recovered
```

</details>
