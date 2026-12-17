# Where is my ConfigMap stored?

ConfigMap `needle` exists in Namespace `etcd-39`. Write the **key** under which it is stored in etcd to `/course/etcd/39/key.txt`.

<details>
<summary>Hint</summary>

`etcdctl get /registry/configmaps/ --prefix --keys-only`

</details>

<details>
<summary>Show solution</summary>

```bash
echo /registry/configmaps/etcd-39/needle > /course/etcd/39/key.txt
```

</details>
