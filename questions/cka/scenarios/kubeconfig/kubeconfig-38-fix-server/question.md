# The kubeconfig does not work

`kubectl --kubeconfig /course/kubeconfig/38/admin.conf get nodes` fails. Fix the file.

<details>
<summary>Hint</summary>

`kubectl config set-cluster <name> --server=...`

</details>

<details>
<summary>Show solution</summary>

```bash
sed -i 's|:6344|:6443|' /course/kubeconfig/38/admin.conf
```

</details>
