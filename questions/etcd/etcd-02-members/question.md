# Is etcd healthy?

Query the etcd of the cluster with `etcdctl`, which is installed on the control plane.

1. Save the list of members, as a table, to `/course/etcd2/members.txt`
2. Save the status of the endpoint `https://127.0.0.1:2379`, as a table, to `/course/etcd2/status.txt`

<details>
<summary>Hint 1</summary>

etcd requires a client certificate. Without `--cacert`, `--cert` and `--key` the command just times out.

</details>

<details>
<summary>Hint 2</summary>

`etcdctl member list -w table` and `etcdctl endpoint status -w table`. The flags can also be set as `ETCDCTL_*` environment variables.

</details>

<details>
<summary>Show solution</summary>

```bash
export ETCDCTL_ENDPOINTS=https://127.0.0.1:2379
export ETCDCTL_CACERT=/etc/kubernetes/pki/etcd/ca.crt
export ETCDCTL_CERT=/etc/kubernetes/pki/etcd/server.crt
export ETCDCTL_KEY=/etc/kubernetes/pki/etcd/server.key

etcdctl endpoint health
etcdctl member list -w table > /course/etcd2/members.txt
etcdctl endpoint status -w table > /course/etcd2/status.txt
```

Exporting the `ETCDCTL_*` variables once saves you from typing the four flags on every command.

</details>
