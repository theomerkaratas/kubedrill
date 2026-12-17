# Two files into one

Merge `/course/kubeconfig/37/a.conf` and `/course/kubeconfig/37/b.conf` into one self-contained file `/course/kubeconfig/37/merged.conf`.

<details>
<summary>Hint</summary>

`KUBECONFIG=a:b kubectl config view --flatten`

</details>

<details>
<summary>Show solution</summary>

```bash
KUBECONFIG=/course/kubeconfig/37/a.conf:/course/kubeconfig/37/b.conf kubectl config view --flatten > /course/kubeconfig/37/merged.conf
```

</details>
