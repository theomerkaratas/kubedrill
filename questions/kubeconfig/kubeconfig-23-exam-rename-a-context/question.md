# Rename a context

The kubeconfig for this task is `/course/kubeconfig-23/config`. Leave your normal kubeconfig alone.

Rename context `stage` to `staging-frankfurt`.

<details>
<summary>Hint</summary>

`rename-context`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl config --kubeconfig=/course/kubeconfig-23/config rename-context stage staging-frankfurt
```

</details>
