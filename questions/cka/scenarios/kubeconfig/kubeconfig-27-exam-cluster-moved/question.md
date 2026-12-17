# Cluster moved

The kubeconfig for this task is `/course/kubeconfig-27/config`. Leave your normal kubeconfig alone.

The API server of cluster `ankara` moved to `https://10.30.0.99:6443`. Update the kubeconfig.

<details>
<summary>Hint</summary>

`set-cluster`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl config --kubeconfig=/course/kubeconfig-27/config set-cluster ankara --server=https://10.30.0.99:6443
```

</details>
