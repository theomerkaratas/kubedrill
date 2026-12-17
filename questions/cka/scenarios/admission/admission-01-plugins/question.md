# Which plugins are switched on?

Find the value of `--enable-admission-plugins` of this cluster's API server and write it (only the value) into `/course/ad01/plugins.txt`.

<details>
<summary>Hint 1</summary>

`/etc/kubernetes/manifests/kube-apiserver.yaml`

</details>

<details>
<summary>Show solution</summary>

```bash
grep -- '--enable-admission-plugins=' /etc/kubernetes/manifests/kube-apiserver.yaml | cut -d= -f2 > /course/ad01/plugins.txt
```

Many plugins are on by default and do not appear in this flag.

</details>
