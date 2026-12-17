# Where does a Secret live?

Kubernetes stores all of its objects in etcd. Using `etcdctl` against the etcd of the cluster:

1. Find the key under which Secret `db-pass` of Namespace `etcd-explore` is stored, and write the full key to `/course/etcd3/key.txt`
2. Count how many Secrets of Namespace `etcd-explore` are stored in etcd, and write the number to `/course/etcd3/count.txt`

<details>
<summary>Hint 1</summary>

All Kubernetes objects are stored below `/registry`. `etcdctl get /registry --prefix --keys-only` lists them.

</details>

<details>
<summary>Hint 2</summary>

Secrets are stored as `/registry/secrets/<namespace>/<name>`. `--keys-only` prints an empty line after every key.

</details>

<details>
<summary>Show solution</summary>

```bash
export ETCDCTL_ENDPOINTS=https://127.0.0.1:2379
export ETCDCTL_CACERT=/etc/kubernetes/pki/etcd/ca.crt
export ETCDCTL_CERT=/etc/kubernetes/pki/etcd/server.crt
export ETCDCTL_KEY=/etc/kubernetes/pki/etcd/server.key

etcdctl get /registry/secrets/etcd-explore/ --prefix --keys-only

etcdctl get /registry --prefix --keys-only | grep '/db-pass$' > /course/etcd3/key.txt
etcdctl get /registry/secrets/etcd-explore/ --prefix --keys-only | grep -c . > /course/etcd3/count.txt
```

Try `etcdctl get /registry/secrets/etcd-explore/db-pass`: the value is readable. That is why access to etcd equals access to every Secret, unless encryption at rest is enabled.

</details>
