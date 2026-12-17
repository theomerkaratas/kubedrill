# Which plugins are switched on?

Write the value of the API server's `--enable-admission-plugins` flag to `/course/admission/38/plugins.txt`.

<details>
<summary>Hint</summary>

`/etc/kubernetes/manifests/kube-apiserver.yaml`

</details>

<details>
<summary>Show solution</summary>

```bash
grep -- --enable-admission-plugins /etc/kubernetes/manifests/kube-apiserver.yaml | cut -d= -f2 > /course/admission/38/plugins.txt
```

</details>
