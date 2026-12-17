# Drill: Take an etcd snapshot (2/5)

Save a snapshot of etcd to `/course/dretd17/before-upgrade.db`.

<details>
<summary>Hint 1</summary>

The command pattern is on the intro screen. Only the values change.

</details>

<details>
<summary>Show solution</summary>

```bash
ETCDCTL_API=3 etcdctl snapshot save /course/dretd17/before-upgrade.db --endpoints=https://127.0.0.1:2379 --cacert=/etc/kubernetes/pki/etcd/ca.crt --cert=/etc/kubernetes/pki/etcd/server.crt --key=/etc/kubernetes/pki/etcd/server.key
```

Try the next repetition without looking at the solution.

</details>
