# Client port or peer port?

Write the port that etcd uses for **peer** communication into `/course/nn06/peer.txt`.

<details>
<summary>Hint 1</summary>

Look for `--listen-peer-urls` in the etcd manifest, or use `ss -lntp | grep etcd`.

</details>

<details>
<summary>Show solution</summary>

```bash
grep listen-peer-urls /etc/kubernetes/manifests/etcd.yaml
echo 2380 > /course/nn06/peer.txt
```

A firewall that allows 2379 but not 2380 gives you members that cannot form a cluster.

</details>
