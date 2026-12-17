# Which admission plugins are enabled

Write the admission plugins that are **explicitly enabled** on the kube-apiserver of this cluster (the value of its flag) to `/course/admission-29/plugins`.

<details>
<summary>Hint</summary>

The API server is a static Pod.

</details>

<details>
<summary>Show solution</summary>

```bash
grep -oP -- '--enable-admission-plugins=\K.*' /etc/kubernetes/manifests/kube-apiserver.yaml > /course/admission-29/plugins
```

</details>
