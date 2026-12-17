# Merge two kubeconfigs

The kubeconfig for this task is `/course/kubeconfig-29/config`. Leave your normal kubeconfig alone.

A second file `/course/kubeconfig-29/izmir` describes another cluster. Write **one** self-contained kubeconfig with everything from both files to `/course/kubeconfig-29/merged`.

<details>
<summary>Hint</summary>

`KUBECONFIG=a:b kubectl config view --flatten`

</details>

<details>
<summary>Show solution</summary>

```bash
KUBECONFIG=/course/kubeconfig-29/config:/course/kubeconfig-29/izmir kubectl config view --flatten > /course/kubeconfig-29/merged
```

</details>
