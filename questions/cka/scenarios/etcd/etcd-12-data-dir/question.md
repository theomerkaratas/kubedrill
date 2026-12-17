# Where does etcd keep its data?

Write the data directory of etcd into `/course/et12/datadir.txt`.

<details>
<summary>Hint 1</summary>

`grep data-dir /etc/kubernetes/manifests/etcd.yaml`

</details>

<details>
<summary>Show solution</summary>

```bash
grep -- '--data-dir=' /etc/kubernetes/manifests/etcd.yaml | cut -d= -f2 > /course/et12/datadir.txt
```

The same path also appears as a `hostPath` volume in the manifest. In a restore you usually change that.

</details>
